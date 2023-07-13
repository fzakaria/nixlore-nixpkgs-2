From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cgit: add locationConfig for nginx configuration
Date: Thu, 13 Jul 2023 11:03:48 +0000
Message-ID: <243253.patch.ead26720b204@nixpkgs.nixlore.dev>
In-Reply-To: <243253@nixpkgs.nixlore.dev>
References: <243253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243253/commits/ead26720b204ce34d8168aa58fd6f721c56fc4d1
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cgit.nix | 57 +++++++++++++++-------
 nixos/tests/cgit.nix                       | 13 ++++-
 2 files changed, 50 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
index a9826edfc758..22c8451193b7 100644
--- a/nixos/modules/services/networking/cgit.nix
+++ b/nixos/modules/services/networking/cgit.nix
@@ -100,6 +100,21 @@ let
         type = lib.types.lines;
         default = "";
       };
+
+      locationConfig = lib.mkOption {
+        description = "Additional declarative location config for nginx";
+        type = lib.types.submodule (
+          import ../web-servers/nginx/location-options.nix { inherit lib config; }
+        );
+        default = { };
+        example = lib.literalExpression ''
+          {
+            basicAuth = {
+              user = "password";
+            };
+          }
+        '';
+      };
     };
   };
 
@@ -329,24 +344,30 @@ in
               ]
           )
           ++ (lib.mapAttrsToList (loc: locCfg: {
-            "~ ${regexLocation loc}/.+/(info/refs|git-upload-pack)" = {
-              fastcgiParams = rec {
-                SCRIPT_FILENAME = "${pkgs.git}/libexec/git-core/git-http-backend";
-                GIT_HTTP_EXPORT_ALL = "1";
-                GIT_PROJECT_ROOT = gitProjectRoot locCfg;
-                HOME = GIT_PROJECT_ROOT;
-              };
-              extraConfig = mkFastcgiPass { inherit loc locCfg; };
-            };
-            "${stripLocation loc}/" = {
-              fastcgiParams = {
-                SCRIPT_FILENAME = "${vhostCfg.package}/cgit/cgit.cgi";
-                QUERY_STRING = "$args";
-                HTTP_HOST = "$server_name";
-                CGIT_CONFIG = mkCgitrc loc locCfg;
-              };
-              extraConfig = mkFastcgiPass { inherit loc locCfg; };
-            };
+            "~ ${regexLocation loc}/.+/(info/refs|git-upload-pack)" = lib.mkMerge [
+              locCfg.locationConfig
+              {
+                fastcgiParams = rec {
+                  SCRIPT_FILENAME = "${pkgs.git}/libexec/git-core/git-http-backend";
+                  GIT_HTTP_EXPORT_ALL = "1";
+                  GIT_PROJECT_ROOT = gitProjectRoot locCfg;
+                  HOME = GIT_PROJECT_ROOT;
+                };
+                extraConfig = mkFastcgiPass { inherit loc locCfg; };
+              }
+            ];
+            "${stripLocation loc}/" = lib.mkMerge [
+              locCfg.locationConfig
+              {
+                fastcgiParams = {
+                  SCRIPT_FILENAME = "${vhostCfg.package}/cgit/cgit.cgi";
+                  QUERY_STRING = "$args";
+                  HTTP_HOST = "$server_name";
+                  CGIT_CONFIG = mkCgitrc loc locCfg;
+                };
+                extraConfig = mkFastcgiPass { inherit loc locCfg; };
+              }
+            ];
           }) vhostCfg.locations)
         );
       }) cfg.virtualHosts;
diff --git a/nixos/tests/cgit.nix b/nixos/tests/cgit.nix
index 8be49d6ca9a4..73f4cc8a3265 100644
--- a/nixos/tests/cgit.nix
+++ b/nixos/tests/cgit.nix
@@ -35,6 +35,11 @@ in
                     desc = "some-repo description";
                   };
                 };
+                locationConfig = {
+                  basicAuth = {
+                    git = "password";
+                  };
+                };
               };
               "/scan-path/" = {
                 scanPath = "/var/lib/git/scan-path";
@@ -58,7 +63,7 @@ in
       from typing import Optional
 
       locations = {
-          "(c)git": None,
+          "(c)git": "git:password",
           "scan-path": None,
       }
 
@@ -88,7 +93,8 @@ in
 
       server.succeed("curl -fsS http://localhost/robots.txt | diff -u - ${robotsTxt}")
 
-      server.succeed(f"curl -fsS {curl_url('(c)git')} | grep -F 'some-repo description'")
+      server.fail(f"curl -fsS {curl_url('(c)git')}")
+      server.succeed(f"curl -fsS {curl_url('(c)git', auth=locations['(c)git'])} | grep -F 'some-repo description'")
 
       for location, auth in locations.items():
           server.succeed("${pkgs.writeShellScript "setup-cgit-test-repo" ''
@@ -111,5 +117,8 @@ in
               f"git clone {git_url(location, 'some-repo', auth)} {shlex.quote(location)}/some-repo",
               f"diff -u {shlex.quote(location)}/reference/date.txt {shlex.quote(location)}/some-repo/date.txt"
           )
+
+      server.fail(f"GIT_ASKPASS=true git clone {git_url('(c)git', 'some-repo')} '(c)git/some-repo-2'")
+      server.succeed(f"GIT_ASKPASS=true git clone {git_url('scan-path', 'some-repo')} 'scan-path/some-repo-2'")
     '';
 }
