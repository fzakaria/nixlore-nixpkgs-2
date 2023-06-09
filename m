From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] nixos/web-apps/baserow: run Nuxt frontend
Date: Fri, 09 Jun 2023 16:32:53 +0000
Message-ID: <236877.patch.cb3176c6e168@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/cb3176c6e168d1a925d83a9c259ef0a5892acbbc
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/baserow.nix | 26 ++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/baserow.nix b/nixos/modules/services/web-apps/baserow.nix
index 2cb073f8b6af..9fbb904f7223 100644
--- a/nixos/modules/services/web-apps/baserow.nix
+++ b/nixos/modules/services/web-apps/baserow.nix
@@ -8,6 +8,7 @@ let
       (cfg.package.python.pkgs.toPythonModule cfg.package)
     ];
   };
+  ui = cfg.package.ui;
   pythonPath = "${penv}/${cfg.package.python.sitePackages}/";
   defaultEnvironment = cfg.environment // {
     PYTHONPATH = pythonPath;
@@ -119,8 +120,31 @@ in
             '';
           };
         };
+        baserow-nuxt = {
+          description = "Baserow Nuxt service (frontend)";
+          wantedBy = [ "baserow.target" ];
+          requires = [ "baserow-prepare.service" ];
+          after = [ "baserow-prepare.service" ];
+
+          environment = defaultEnvironment // {
+            NODE_MODULES = "${ui}/node_modules";
+            NODE_OPTIONS = "--openssl-legacy-provider";
+          };
+
+          preStart = ''
+            ln -sf ${ui}/.nuxt /var/lib/baserow/.nuxt
+          '';
+
+          serviceConfig = defaultServiceConfig // {
+            WorkingDirectory = "/var/lib/baserow";
+            # https://github.com/nuxt/nuxt/issues/20714
+            ExecStart = ''
+              ${ui}/node_modules/.bin/nuxt start
+            '';
+          };
+        };
         baserow-wsgi = {
-          description = "Baserow WSGI service";
+          description = "Baserow WSGI service (backend)";
           wantedBy = [ "baserow.target" ];
           requires = [ "baserow-prepare.service" ];
           after = [ "baserow-prepare.service" ];
