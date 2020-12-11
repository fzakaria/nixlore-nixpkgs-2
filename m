From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/62] mi2ly: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:29:20 +0000
Message-ID: <106625.patch.543ba8ab498a@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/543ba8ab498a7c7ddef06ef20b854f5f6ebab7f6
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 386772b665a51b90faaec2e4f8843c428e65455d by xeji on 2018-04-11 (commited on 2018-04-12)
---
 pkgs/applications/audio/mi2ly/default.nix     | 41 -------------------
 .../applications/audio/mi2ly/default.upstream |  3 --
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 deletions(-)
 delete mode 100644 pkgs/applications/audio/mi2ly/default.nix
 delete mode 100644 pkgs/applications/audio/mi2ly/default.upstream

diff --git a/pkgs/applications/audio/mi2ly/default.nix b/pkgs/applications/audio/mi2ly/default.nix
deleted file mode 100644
index 58c1690a9bb0..000000000000
--- a/pkgs/applications/audio/mi2ly/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{stdenv, fetchurl}:
-let
-  s = # Generated upstream information
-  rec {
-    baseName="mi2ly";
-    version="0.12";
-    name="${baseName}-${version}";
-    hash="1b14zcwlvnxhjxr3ymyzg0mg4sbijkinzpxm641s859jxcgylmll";
-    url="https://download.savannah.gnu.org/releases/mi2ly/mi2ly.0.12.tar.bz2";
-    sha256="1b14zcwlvnxhjxr3ymyzg0mg4sbijkinzpxm641s859jxcgylmll";
-  };
-  buildInputs = [
-  ];
-in
-stdenv.mkDerivation {
-  inherit (s) name version;
-  inherit buildInputs;
-  src = fetchurl {
-    inherit (s) url sha256;
-  };
-
-  sourceRoot=".";
-
-  hardeningDisable = [ "format" ];
-
-  buildPhase = "./cc";
-  installPhase = ''
-    mkdir -p "$out"/{bin,share/doc/mi2ly}
-    cp mi2ly "$out/bin"
-    cp README Doc.txt COPYING Manual.txt "$out/share/doc/mi2ly"
-  '';
-
-  meta = {
-    inherit (s) version;
-    description = ''MIDI to Lilypond converter'';
-    license = stdenv.lib.licenses.gpl2Plus ;
-    maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
-    broken = true; # 2018-04-11
-  };
-}
diff --git a/pkgs/applications/audio/mi2ly/default.upstream b/pkgs/applications/audio/mi2ly/default.upstream
deleted file mode 100644
index 0b2607989aa2..000000000000
--- a/pkgs/applications/audio/mi2ly/default.upstream
+++ /dev/null
@@ -1,3 +0,0 @@
-url https://download.savannah.gnu.org/releases/mi2ly/
-ensure_choice
-version '.*/mi2ly[.]([0-9.]+)[.]tar.*' '\1'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a799dbed8e5..cedddf11a2a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21544,8 +21544,6 @@ in
 
   mindforger = libsForQt514.callPackage ../applications/editors/mindforger { };
 
-  mi2ly = callPackage ../applications/audio/mi2ly {};
-
   moe =  callPackage ../applications/editors/moe { };
 
   multibootusb = libsForQt514.callPackage ../applications/misc/multibootusb { qt5 = qt514; };
