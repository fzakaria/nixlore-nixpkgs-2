From: "ppom" <ppom@ppom.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add description to slskd module options
Date: Tue, 23 May 2023 16:45:38 +0000
Message-ID: <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
In-Reply-To: <233648@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648/commits/4240e77d5290640ea2d46d6ebb3d40c3fef60cf9
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/slskd.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 30beb7c93d28..33353a59440c 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -11,6 +11,12 @@ in {
     package = mkPackageOptionMD pkgs "slskd" { };
 
     nginx = mkOption {
+      description = lib.mdDoc "options for nginx";
+      example = {
+        enable = true;
+        domain = "example.com";
+        contextPath = "/slskd";
+      };
       type = submodule ({name, config, ...}: {
         options = {
           enable = mkEnableOption "enable nginx as a reverse proxy";
@@ -81,13 +87,16 @@ in {
               type = path;
               default = config.services.slskd.nginx.contextPath;
               defaultText = "config.services.slskd.nginx.contextPath";
+              description = lib.mdDoc ''
+                The context path, i.e., the last part of the slskd URL
+              '';
             };
           };
 
           shares = {
             directories = mkOption {
               type = listOf str;
-              description = ''
+              description = lib.mdDoc ''
                 Paths to your shared directories. See
                 [documentation](https://github.com/slskd/slskd/blob/master/docs/config.md#directories)
                 for advanced usage
