From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eli: add missing tk build input
Date: Sun, 26 Sep 2021 20:13:22 +0000
Message-ID: <139566.patch.f793cb0fcb97@nixpkgs.nixlore.dev>
In-Reply-To: <139566@nixpkgs.nixlore.dev>
References: <139566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139566/commits/f793cb0fcb974470acf3931c4eb11ca30a7a5f39
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change eli was failing to link against -ltk8.6:
  https://hydra.nixos.org/build/154304087
---
 pkgs/development/compilers/eli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/eli/default.nix b/pkgs/development/compilers/eli/default.nix
index 8920e34b6ee1..b06344143801 100644
--- a/pkgs/development/compilers/eli/default.nix
+++ b/pkgs/development/compilers/eli/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     ncurses
     fontconfig
+    tk
   ] ++ (with xorg; [
     libX11.dev
     libXt.dev
