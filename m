From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] move muon to muonlang
Date: Wed, 13 Apr 2022 01:43:26 +0000
Message-ID: <168435.patch.9801fb6c1a0a@nixpkgs.nixlore.dev>
In-Reply-To: <168435@nixpkgs.nixlore.dev>
References: <168435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168435/commits/9801fb6c1a0ae7e325443ff2fb0c61700865fbf3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to avoid clashing the (future) muon (a meson replacement).
---
 pkgs/development/compilers/muon/default.nix   | 34 -------------------
 .../compilers/muonlang/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 35 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/development/compilers/muon/default.nix
 create mode 100644 pkgs/development/compilers/muonlang/default.nix

diff --git a/pkgs/development/compilers/muon/default.nix b/pkgs/development/compilers/muon/default.nix
deleted file mode 100644
index aef02bca970d..000000000000
--- a/pkgs/development/compilers/muon/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, makeWrapper }:
-
-stdenv.mkDerivation rec {
-  pname = "muon";
-  version = "2019-11-27";
-
-  src = fetchFromGitHub {
-    owner = "nickmqb";
-    repo = pname;
-    rev = "6d3a5054ae75b0e5a0ae633cf8cbc3e2a054f8b3";
-    sha256 = "1sb1i08421jxlx791g8nh4l239syaj730hagkzc159g0z65614zz";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildPhase = ''
-    mkdir -p $out/bin $out/share/mu
-    cp -r lib $out/share/mu
-    ${stdenv.cc.targetPrefix}cc -o $out/bin/mu-unwrapped bootstrap/mu64.c
-  '';
-
-  installPhase = ''
-    makeWrapper $out/bin/mu-unwrapped $out/bin/mu \
-      --add-flags $out/share/mu/lib/core.mu
-  '';
-
-  meta = with lib; {
-    description = "Modern low-level programming language";
-    homepage = "https://github.com/nickmqb/muon";
-    license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/compilers/muonlang/default.nix b/pkgs/development/compilers/muonlang/default.nix
new file mode 100644
index 000000000000..aef02bca970d
--- /dev/null
+++ b/pkgs/development/compilers/muonlang/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, fetchFromGitHub, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "muon";
+  version = "2019-11-27";
+
+  src = fetchFromGitHub {
+    owner = "nickmqb";
+    repo = pname;
+    rev = "6d3a5054ae75b0e5a0ae633cf8cbc3e2a054f8b3";
+    sha256 = "1sb1i08421jxlx791g8nh4l239syaj730hagkzc159g0z65614zz";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildPhase = ''
+    mkdir -p $out/bin $out/share/mu
+    cp -r lib $out/share/mu
+    ${stdenv.cc.targetPrefix}cc -o $out/bin/mu-unwrapped bootstrap/mu64.c
+  '';
+
+  installPhase = ''
+    makeWrapper $out/bin/mu-unwrapped $out/bin/mu \
+      --add-flags $out/share/mu/lib/core.mu
+  '';
+
+  meta = with lib; {
+    description = "Modern low-level programming language";
+    homepage = "https://github.com/nickmqb/muon";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Br1ght0ne ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7a0b0a21dfa..94c747e3e65b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13111,7 +13111,7 @@ with pkgs;
 
   mozart2-binary = callPackage ../development/compilers/mozart/binary.nix { };
 
-  muon = callPackage ../development/compilers/muon { };
+  muonlang = callPackage ../development/compilers/muonlang { };
 
   inherit (callPackages ../development/compilers/nim { })
     nim-unwrapped nimble-unwrapped nim;
