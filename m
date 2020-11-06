From: "scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pylance: init at 2020.11.2
Date: Fri, 06 Nov 2020 16:25:56 +0000
Message-ID: <103025.patch.b2e7efe29fc4@nixpkgs.nixlore.dev>
In-Reply-To: <103025@nixpkgs.nixlore.dev>
References: <103025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103025/commits/b2e7efe29fc42e9036cb005c49db2eb82ea66e4f
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 53796981e59c..da53874c4786 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, callPackage, vscode-utils, llvmPackages_8, llvmPackages_latest }:
+{ stdenv, callPackage, vscode-utils, nodePackages, llvmPackages_8, llvmPackages_latest }:
 
 let
   inherit (vscode-utils) buildVscodeMarketplaceExtension;
@@ -155,6 +155,21 @@ stdenv.lib.mapAttrs (_n: stdenv.lib.recurseIntoAttrs)
 
   ms-vscode.cpptools = callPackage ./cpptools {};
 
+  ms-python.vscode-pylance = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-pylance";
+      publisher = "MS-python";
+      version = "2020.11.2";
+      sha256 = "0n2dm21vgzir3hx1m3pmx7jq4zy3hdxfsandd2wv5da4fs9b5g50";
+    };
+
+    buildInputs = [ nodePackages.pyright ];
+
+    meta = {
+      license = stdenv.lib.licenses.unfree;
+    };
+  };
+
   ms-vscode-remote.remote-ssh = callPackage ./remote-ssh {};
 
   ms-python.python = callPackage ./python {
