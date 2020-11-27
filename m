From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabnine: fix binary permissions
Date: Fri, 27 Nov 2020 14:08:12 +0000
Message-ID: <105149.patch.b0c41d02fbf8@nixpkgs.nixlore.dev>
In-Reply-To: <105149@nixpkgs.nixlore.dev>
References: <105149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105149/commits/b0c41d02fbf8433337850bf870b8c3c2eba0fa42
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tabnine/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
index 6e49bd2aafc5..6c54e8f3c405 100644
--- a/pkgs/development/tools/tabnine/default.nix
+++ b/pkgs/development/tools/tabnine/default.nix
@@ -23,8 +23,7 @@ in stdenv.mkDerivation rec {
   dontUnpack = true;
 
   installPhase = ''
-    mkdir -p $out/bin
-    ln -s $src $out/bin/TabNine
+    install -Dm755 $src $out/bin/TabNine
   '';
 
   meta = with lib; {
