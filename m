From: =?utf-8?q?Laure=CE=B7t?= <laurent@fainsin.bzh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codeberg-pages: init at v4.6.2
Date: Sat, 15 Apr 2023 16:31:25 +0000
Message-ID: <226303.patch.587f267c7d99@nixpkgs.nixlore.dev>
In-Reply-To: <226303@nixpkgs.nixlore.dev>
References: <226303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226303/commits/587f267c7d99c1ea9049ad04339f9ec3aa2f7ff9
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../codeberg-pages/default.nix                | 30 ++++++++++
 .../codeberg-pages/disable_httptest.patch     | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/tools/continuous-integration/codeberg-pages/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/codeberg-pages/disable_httptest.patch

diff --git a/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix b/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix
new file mode 100644
index 000000000000..b3d03435715c
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchFromGitea, buildGoModule }:
+
+buildGoModule rec {
+  pname = "codeberg-pages";
+  version = "4.6.2";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "Codeberg";
+    repo = "pages-server";
+    rev = "ce241fa40adee2b12f8e225db98e09a45bc2acbb";
+    sha256 = "sha256-mL2Xs7eyldoZK4zrX6WFlFtwdLN0iVyl1Qh8X6b2u9c=";
+  };
+
+  vendorSha256 = "sha256-R/LuZkA2xHmu7SO3BVyK1C6n9U+pYn50kNkyLltn2ng=";
+
+  patches = [ ./disable_httptest.patch ];
+
+  ldflags = [ "-s" "-w" ];
+
+  tags = [ "sqlite" "sqlite_unlock_notify" "netgo" ];
+
+  meta = with lib; {
+    mainProgram = "codeberg-pages";
+    maintainers = with maintainers; [ laurent-f1z1 ];
+    license = licenses.eupl12;
+    homepage = "https://codeberg.org/Codeberg/pages-server";
+    description = "Static websites hosting from Gitea repositories";
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/codeberg-pages/disable_httptest.patch b/pkgs/development/tools/continuous-integration/codeberg-pages/disable_httptest.patch
new file mode 100644
index 000000000000..2095b603badc
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/codeberg-pages/disable_httptest.patch
@@ -0,0 +1,55 @@
+diff --git a/server/handler/handler_test.go b/server/handler/handler_test.go
+deleted file mode 100644
+index 626564a..0000000
+--- a/server/handler/handler_test.go
++++ /dev/null
+@@ -1,49 +0,0 @@
+-package handler
+-
+-import (
+-	"net/http/httptest"
+-	"testing"
+-	"time"
+-
+-	"codeberg.org/codeberg/pages/server/cache"
+-	"codeberg.org/codeberg/pages/server/gitea"
+-	"github.com/rs/zerolog/log"
+-)
+-
+-func TestHandlerPerformance(t *testing.T) {
+-	giteaClient, _ := gitea.NewClient("https://codeberg.org", "", cache.NewKeyValueCache(), false, false)
+-	testHandler := Handler(
+-		"codeberg.page", "raw.codeberg.org",
+-		giteaClient,
+-		"https://docs.codeberg.org/pages/raw-content/",
+-		[]string{"/.well-known/acme-challenge/"},
+-		[]string{"raw.codeberg.org", "fonts.codeberg.org", "design.codeberg.org"},
+-		cache.NewKeyValueCache(),
+-		cache.NewKeyValueCache(),
+-	)
+-
+-	testCase := func(uri string, status int) {
+-		t.Run(uri, func(t *testing.T) {
+-			req := httptest.NewRequest("GET", uri, nil)
+-			w := httptest.NewRecorder()
+-
+-			log.Printf("Start: %v\n", time.Now())
+-			start := time.Now()
+-			testHandler(w, req)
+-			end := time.Now()
+-			log.Printf("Done: %v\n", time.Now())
+-
+-			resp := w.Result()
+-
+-			if resp.StatusCode != status {
+-				t.Errorf("request failed with status code %d", resp.StatusCode)
+-			} else {
+-				t.Logf("request took %d milliseconds", end.Sub(start).Milliseconds())
+-			}
+-		})
+-	}
+-
+-	testCase("https://mondstern.codeberg.page/", 404) // TODO: expect 200
+-	testCase("https://codeberg.page/", 404)           // TODO: expect 200
+-	testCase("https://example.momar.xyz/", 424)
+-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a33c283133cc..022958490846 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6449,6 +6449,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  codeberg-pages = callPackage ../development/tools/continuous-integration/codeberg-pages { };
+
   codebraid = callPackage ../tools/misc/codebraid { };
 
   codevis = callPackage ../tools/misc/codevis { };
