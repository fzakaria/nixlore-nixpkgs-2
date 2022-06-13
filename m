From: "Matthew Kenigsberg" <matthewkenigsberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11611009
Date: Mon, 13 Jun 2022 23:03:38 +0000
Message-ID: <177580.patch.57f641e4a392@nixpkgs.nixlore.dev>
In-Reply-To: <177580@nixpkgs.nixlore.dev>
References: <177580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177580/commits/57f641e4a39259b713a14a52b5a69f1c934a144d
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow vscode-utils.buildVscodeMarketplaceExtensions to pull vsix from
its default location rather than specifying a GitHub URL, since that URL
404's for the latest release
---
 .../editors/vscode/extensions/python/default.nix         | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/python/default.nix b/pkgs/applications/editors/vscode/extensions/python/default.nix
index 8d6834dceebf..a81b8ff9fc2d 100644
--- a/pkgs/applications/editors/vscode/extensions/python/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/python/default.nix
@@ -59,13 +59,8 @@ in vscode-utils.buildVscodeMarketplaceExtension rec {
   mktplcRef = {
     name = "python";
     publisher = "ms-python";
-    version = "2022.0.1814523869";
-  };
-
-  vsix = fetchurl {
-    name = "${mktplcRef.publisher}-${mktplcRef.name}.zip";
-    url = "https://github.com/microsoft/vscode-python/releases/download/${mktplcRef.version}/ms-python-release.vsix";
-    sha256 = "sha256-JDaimcOUDo9GuFA3mhbbGLwqZE9ejk8pWYc+9PrRhVk=";
+    version = "2022.9.11611009";
+    sha256 = "sha256-rIKxb0WQaJtleukOptShNsKvSaYZPYufu8BKXQUJ5Sg=";
   };
 
   buildInputs = [
