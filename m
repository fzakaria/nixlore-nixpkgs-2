From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-utils: allow lldb to be used as vscode extension again
Date: Mon, 27 Feb 2023 23:45:18 +0000
Message-ID: <218709.patch.f76570ffb263@nixpkgs.nixlore.dev>
In-Reply-To: <218709@nixpkgs.nixlore.dev>
References: <218709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218709/commits/f76570ffb2634dd958c125c47265d1fe02db9a54
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/vscode-utils.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index eff075c49398..10e9330e8b4c 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
@@ -103,15 +103,15 @@ let
 
   toExtensionJsonEntry = ext: rec {
     identifier = {
-      id = ext.vscodeExtUniqueId;
+      id = ext.vscodeExtUniqueId or (lib.head (lib.attrNames (builtins.readDir "${ext}/share/vscode/extensions")));
       uuid = "";
     };
 
-    version = ext.version;
+    version = ext.version or (lib.getversion ext.name);
 
     location = {
       "$mid" = 1;
-      fsPath = ext.outPath + "/share/vscode/extensions/${ext.vscodeExtUniqueId}";
+      fsPath = "${ext.outPath}/share/vscode/extensions/${identifier.id}";
       path = location.fsPath;
       scheme = "file";
     };
@@ -119,7 +119,7 @@ let
     metadata = {
       id = "";
       publisherId = "";
-      publisherDisplayName = ext.vscodeExtPublisher;
+      publisherDisplayName = ext.vscodeExtPublisher or (lib.head (lib.splitString ''\.'' identifier.id));
       targetPlatform = "undefined";
       isApplicationScoped = false;
       updated = false;
