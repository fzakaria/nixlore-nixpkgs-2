From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zbar: fix cross compilation
Date: Mon, 12 Jun 2023 10:31:53 +0000
Message-ID: <237330.patch.95a4cdaba53f@nixpkgs.nixlore.dev>
In-Reply-To: <237330@nixpkgs.nixlore.dev>
References: <237330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237330/commits/95a4cdaba53fdbf5b7d713f0bac390964eb78bd8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes cross compilation for zbar by adding `qtbase` to
its `nativeBuildInputs`.
---
 pkgs/tools/graphics/zbar/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
index 31fd9742d236..f9b84d2656a3 100644
--- a/pkgs/tools/graphics/zbar/default.nix
+++ b/pkgs/tools/graphics/zbar/default.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals enableVideo [
     wrapGAppsHook
     wrapQtAppsHook
+    qtbase
   ];
 
   buildInputs = [
