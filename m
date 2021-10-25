From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/35] adoptopenjdk: add fixme comment disable failglob
Date: Mon, 25 Oct 2021 13:45:15 +0000
Message-ID: <142860.patch.9ad5c0699c33@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/9ad5c0699c33eb5ec0b0e9781195f62550021e43
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
index c6246ecb059b..475ec5ee671d 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
@@ -67,6 +67,8 @@ let result = stdenv.mkDerivation rec {
     mv $sourceRoot $out
 
     # jni.h expects jni_md.h to be in the header search path.
+    # FIXME this glob pattern fails. It should pass without the shopt line
+    shopt -u failglob
     ln -s $out/include/linux/*_md.h $out/include/
 
     rm -rf $out/demo
