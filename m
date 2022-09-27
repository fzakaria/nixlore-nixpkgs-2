From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxModules.opentelemetry: Init at 1.0.1
Date: Tue, 27 Sep 2022 09:55:35 +0000
Message-ID: <193160.patch.af83e5f17283@nixpkgs.nixlore.dev>
In-Reply-To: <193160@nixpkgs.nixlore.dev>
References: <193160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193160/commits/af83e5f17283f145bd1a660bd8a7b8d30474361c
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 555615a83f54..7a8edb12955a 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -303,6 +303,30 @@ in
     inputs = [ pkgs.opentracing-cpp ];
   };
 
+  opentelemetry = {
+    src = fetchFromGitHub {
+      owner = "open-telemetry";
+      repo = "opentelemetry-cpp-contrib";
+      rev = "webserver/v1.0.1";
+      hash = "sha256-mf823DYhGLqP7lBtF6vH0JyGiykCi10pEzRvVj+qBLA=";
+      # Adds a missing header and moves the module to the root of the store path
+      postFetch = ''
+        mv $out/instrumentation/nginx .
+        sed -i '1s/^/#include <grpcpp\/grpcpp.h>\n/' nginx/src/otel_ngx_module.cpp
+
+        rm -rf $out
+        mv nginx $out
+      '';
+    };
+
+    inputs = with pkgs; [ opentelemetry-cpp protobuf grpc curl ];
+
+    meta = {
+      description = "Adds OpenTelemetry distributed tracing support to nginx";
+      license = lib.licenses.asl20;
+    };
+  };
+
   pagespeed =
     let
       version = pkgs.psol.version;
