From: "Sarunas Valaskevicius" <rakatan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openjdk11: use symlink instead of another copy for src.zip
Date: Mon, 10 Aug 2020 13:42:42 +0000
Message-ID: <95081.patch.daadfcfb8247@nixpkgs.nixlore.dev>
In-Reply-To: <95081@nixpkgs.nixlore.dev>
References: <95081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95081/commits/daadfcfb82470095f598c8d6862dee031706a636
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/11.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/openjdk/11.nix b/pkgs/development/compilers/openjdk/11.nix
index 868b2b9cb610..30b56ecba11c 100644
--- a/pkgs/development/compilers/openjdk/11.nix
+++ b/pkgs/development/compilers/openjdk/11.nix
@@ -77,7 +77,6 @@ let
       mkdir -p $out/lib
 
       mv build/*/images/jdk $out/lib/openjdk
-      mv build/*/support/src.zip $out/lib/src.zip
 
       # Remove some broken manpages.
       rm -rf $out/lib/openjdk/man/ja*
@@ -86,6 +85,7 @@ let
       mkdir -p $out/share
       ln -s $out/lib/openjdk/include $out/include
       ln -s $out/lib/openjdk/man $out/share/man
+      ln -s $out/lib/openjdk/lib/src.zip $out/lib/src.zip
 
       # jni.h expects jni_md.h to be in the header search path.
       ln -s $out/include/linux/*_md.h $out/include/
