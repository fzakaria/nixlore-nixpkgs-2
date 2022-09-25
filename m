From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-server: add vscode-with-extensions compatibility
Date: Sun, 25 Sep 2022 13:38:01 +0000
Message-ID: <192889.patch.53077eb1be9d@nixpkgs.nixlore.dev>
In-Reply-To: <192889@nixpkgs.nixlore.dev>
References: <192889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192889/commits/53077eb1be9da77cb117718b93594f2f3541fa2d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/code-server.nix | 12 +++++++++++-
 pkgs/servers/code-server/default.nix            |  3 +++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
index fa7d4a348c23..11601f6c3044 100644
--- a/nixos/modules/services/web-apps/code-server.nix
+++ b/nixos/modules/services/web-apps/code-server.nix
@@ -9,7 +9,17 @@ in {
     services.code-server = {
       enable = lib.mkEnableOption (lib.mdDoc "code-server");
 
-      package = lib.mkPackageOptionMD pkgs "code-server" { };
+      package = lib.mkPackageOptionMD pkgs "code-server" {
+        example = ''
+          pkgs.vscode-with-extensions.override {
+            vscode = pkgs.code-server;
+            vscodeExtensions = with pkgs.vscode-extensions; [
+              bbenoist.nix
+              dracula-theme.theme-dracula
+            ];
+          }
+        '';
+      };
 
       extraPackages = lib.mkOption {
         default = [ ];
diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
index ac93ada2f2e5..1dca87d86439 100644
--- a/pkgs/servers/code-server/default.nix
+++ b/pkgs/servers/code-server/default.nix
@@ -287,6 +287,9 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       inherit (nixosTests) code-server;
     };
+    # vscode-with-extensions compatibility
+    executableName = "code-server";
+    longName = "Visual Studio Code Server";
   };
 
   meta = {
