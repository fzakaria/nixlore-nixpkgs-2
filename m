From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: fix CVE-2022-29170
Date: Fri, 20 May 2022 10:59:03 +0000
Message-ID: <173750.patch.8db1edd66902@nixpkgs.nixlore.dev>
In-Reply-To: <173750@nixpkgs.nixlore.dev>
References: <173750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173750/commits/8db1edd669021281e02b644b6ab86d68b9e6c00e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're still using 8.4.x on 21.11 because 8.5 contained a few breaking
changes[1]. The patch for 8.5[2] was almost compatible with 8.4, but had
to be modified a bit because `New` in `http_client_provider` had a
slightly different signature:

    func New(cfg *setting.Cfg, tracer tracing.Tracer, features featuremgmt.FeatureToggles) *sdkhttpclient.Provider

on 8.4.7 vs

    func New(cfg *setting.Cfg, tracer tracing.Tracer) *sdkhttpclient.Provider

on 8.5.2.

I only had to adjust the signature in the test (because `PluginRequestValidator`
was added), but nothing else because these calls are automatically
resolved via `wire`.

[1] https://github.com/grafana/grafana/releases/tag/v8.5.0
[2] https://github.com/grafana/grafana/commit/2f756845006820de4ad2b33e4be8338b81217d41
---
 .../monitoring/grafana/CVE-2022-29170.patch   | 119 ++++++++++++++++++
 pkgs/servers/monitoring/grafana/default.nix   |   6 +
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/CVE-2022-29170.patch

diff --git a/pkgs/servers/monitoring/grafana/CVE-2022-29170.patch b/pkgs/servers/monitoring/grafana/CVE-2022-29170.patch
new file mode 100644
index 000000000000..21d1bd72dfed
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/CVE-2022-29170.patch
@@ -0,0 +1,119 @@
+diff --git a/pkg/infra/httpclient/httpclientprovider/host_redirect_validation_middleware.go b/pkg/infra/httpclient/httpclientprovider/host_redirect_validation_middleware.go
+new file mode 100644
+index 0000000..7bffa11
+--- /dev/null
++++ b/pkg/infra/httpclient/httpclientprovider/host_redirect_validation_middleware.go
+@@ -0,0 +1,37 @@
++package httpclientprovider
++
++import (
++	"errors"
++	"net/http"
++
++	"github.com/grafana/grafana/pkg/models"
++
++	sdkhttpclient "github.com/grafana/grafana-plugin-sdk-go/backend/httpclient"
++)
++
++const HostRedirectValidationMiddlewareName = "host-redirect-validation"
++
++func RedirectLimitMiddleware(reqValidator models.PluginRequestValidator) sdkhttpclient.Middleware {
++	return sdkhttpclient.NamedMiddlewareFunc(HostRedirectValidationMiddlewareName, func(opts sdkhttpclient.Options, next http.RoundTripper) http.RoundTripper {
++		return sdkhttpclient.RoundTripperFunc(func(req *http.Request) (*http.Response, error) {
++			res, err := next.RoundTrip(req)
++			if err != nil {
++				return nil, err
++			}
++			if res.StatusCode >= 300 && res.StatusCode < 400 {
++				location, locationErr := res.Location()
++				if errors.Is(locationErr, http.ErrNoLocation) {
++					return res, nil
++				}
++				if locationErr != nil {
++					return nil, locationErr
++				}
++
++				if validationErr := reqValidator.Validate(location.String(), nil); validationErr != nil {
++					return nil, validationErr
++				}
++			}
++			return res, nil
++		})
++	})
++}
+diff --git a/pkg/infra/httpclient/httpclientprovider/http_client_provider.go b/pkg/infra/httpclient/httpclientprovider/http_client_provider.go
+index 8c6d602..2e58eb7 100644
+--- a/pkg/infra/httpclient/httpclientprovider/http_client_provider.go
++++ b/pkg/infra/httpclient/httpclientprovider/http_client_provider.go
+@@ -5,6 +5,8 @@ import (
+ 	"net/http"
+ 	"time"
+ 
++	"github.com/grafana/grafana/pkg/models"
++
+ 	sdkhttpclient "github.com/grafana/grafana-plugin-sdk-go/backend/httpclient"
+ 	"github.com/grafana/grafana/pkg/infra/log"
+ 	"github.com/grafana/grafana/pkg/infra/metrics/metricutil"
+@@ -17,7 +19,7 @@ import (
+ var newProviderFunc = sdkhttpclient.NewProvider
+ 
+ // New creates a new HTTP client provider with pre-configured middlewares.
+-func New(cfg *setting.Cfg, tracer tracing.Tracer, features featuremgmt.FeatureToggles) *sdkhttpclient.Provider {
++func New(cfg *setting.Cfg, validator models.PluginRequestValidator, tracer tracing.Tracer, features featuremgmt.FeatureToggles) *sdkhttpclient.Provider {
+ 	logger := log.New("httpclient")
+ 	userAgent := fmt.Sprintf("Grafana/%s", cfg.BuildVersion)
+ 
+@@ -28,6 +30,7 @@ func New(cfg *setting.Cfg, tracer tracing.Tracer, features featuremgmt.FeatureTo
+ 		sdkhttpclient.BasicAuthenticationMiddleware(),
+ 		sdkhttpclient.CustomHeadersMiddleware(),
+ 		ResponseLimitMiddleware(cfg.ResponseLimit),
++		RedirectLimitMiddleware(validator),
+ 	}
+ 
+ 	if cfg.SigV4AuthEnabled {
+diff --git a/pkg/infra/httpclient/httpclientprovider/http_client_provider_test.go b/pkg/infra/httpclient/httpclientprovider/http_client_provider_test.go
+index 9fbafaa..eb18d8c 100644
+--- a/pkg/infra/httpclient/httpclientprovider/http_client_provider_test.go
++++ b/pkg/infra/httpclient/httpclientprovider/http_client_provider_test.go
+@@ -3,6 +3,8 @@ package httpclientprovider
+ import (
+ 	"testing"
+ 
++	"github.com/grafana/grafana/pkg/services/validations"
++
+ 	sdkhttpclient "github.com/grafana/grafana-plugin-sdk-go/backend/httpclient"
+ 	"github.com/grafana/grafana/pkg/infra/tracing"
+ 	"github.com/grafana/grafana/pkg/services/featuremgmt"
+@@ -23,10 +25,10 @@ func TestHTTPClientProvider(t *testing.T) {
+ 		})
+ 		tracer, err := tracing.InitializeTracerForTest()
+ 		require.NoError(t, err)
+-		_ = New(&setting.Cfg{SigV4AuthEnabled: false}, tracer, featuremgmt.WithFeatures())
++		_ = New(&setting.Cfg{SigV4AuthEnabled: false}, &validations.OSSPluginRequestValidator{}, tracer, featuremgmt.WithFeatures())
+ 		require.Len(t, providerOpts, 1)
+ 		o := providerOpts[0]
+-		require.Len(t, o.Middlewares, 6)
++		require.Len(t, o.Middlewares, 7)
+ 		require.Equal(t, TracingMiddlewareName, o.Middlewares[0].(sdkhttpclient.MiddlewareName).MiddlewareName())
+ 		require.Equal(t, DataSourceMetricsMiddlewareName, o.Middlewares[1].(sdkhttpclient.MiddlewareName).MiddlewareName())
+ 		require.Equal(t, SetUserAgentMiddlewareName, o.Middlewares[2].(sdkhttpclient.MiddlewareName).MiddlewareName())
+@@ -47,16 +49,16 @@ func TestHTTPClientProvider(t *testing.T) {
+ 		})
+ 		tracer, err := tracing.InitializeTracerForTest()
+ 		require.NoError(t, err)
+-		_ = New(&setting.Cfg{SigV4AuthEnabled: true}, tracer, featuremgmt.WithFeatures())
++		_ = New(&setting.Cfg{SigV4AuthEnabled: true}, &validations.OSSPluginRequestValidator{}, tracer, featuremgmt.WithFeatures())
+ 		require.Len(t, providerOpts, 1)
+ 		o := providerOpts[0]
+-		require.Len(t, o.Middlewares, 7)
++		require.Len(t, o.Middlewares, 8)
+ 		require.Equal(t, TracingMiddlewareName, o.Middlewares[0].(sdkhttpclient.MiddlewareName).MiddlewareName())
+ 		require.Equal(t, DataSourceMetricsMiddlewareName, o.Middlewares[1].(sdkhttpclient.MiddlewareName).MiddlewareName())
+ 		require.Equal(t, SetUserAgentMiddlewareName, o.Middlewares[2].(sdkhttpclient.MiddlewareName).MiddlewareName())
+ 		require.Equal(t, sdkhttpclient.BasicAuthenticationMiddlewareName, o.Middlewares[3].(sdkhttpclient.MiddlewareName).MiddlewareName())
+ 		require.Equal(t, sdkhttpclient.CustomHeadersMiddlewareName, o.Middlewares[4].(sdkhttpclient.MiddlewareName).MiddlewareName())
+ 		require.Equal(t, ResponseLimitMiddlewareName, o.Middlewares[5].(sdkhttpclient.MiddlewareName).MiddlewareName())
+-		require.Equal(t, SigV4MiddlewareName, o.Middlewares[6].(sdkhttpclient.MiddlewareName).MiddlewareName())
++		require.Equal(t, SigV4MiddlewareName, o.Middlewares[7].(sdkhttpclient.MiddlewareName).MiddlewareName())
+ 	})
+ }
diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 5cf7c66edb10..9a2f405233a1 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -18,6 +18,12 @@ buildGo117Module rec {
     sha256 = "1wi28v1xhav8p2jqkf2gmk1accfcf1w0d6h312d4pns6pkhdabxv";
   };
 
+  patches = [
+    # https://github.com/grafana/grafana/commit/2f756845006820de4ad2b33e4be8338b81217d41, but
+    # rebased onto 8.4.x
+    ./CVE-2022-29170.patch
+  ];
+
   vendorSha256 = "sha256-7ZeOncdiA/0Awg+olJvsLneLQH4zBQka4M81jsxwUdE=";
 
   nativeBuildInputs = [ wire ];
