From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hydrus: Build with pyside2 without qtwebengine
Date: Mon, 21 Mar 2022 00:54:11 +0000
Message-ID: <165042.patch.c98436c06a88@nixpkgs.nixlore.dev>
In-Reply-To: <165042@nixpkgs.nixlore.dev>
References: <165042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165042/commits/c98436c06a886cab8129b101e0121a40e77d419a
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/hydrus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
index fba158efacbe..dee7148baadb 100644
--- a/pkgs/applications/graphics/hydrus/default.nix
+++ b/pkgs/applications/graphics/hydrus/default.nix
@@ -39,7 +39,7 @@ python3Packages.buildPythonPackage rec {
     psutil
     pylzma
     pyopenssl
-    pyside2
+    (pyside2.override { enableQtwebengine = false;})
     pysocks
     pythonPackages.mpv
     pyyaml
