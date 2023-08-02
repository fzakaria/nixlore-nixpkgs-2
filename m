From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fmtoy: unstable-2022-12-23 -> 0.0.0-unstable-2023-05-21
Date: Wed, 02 Aug 2023 11:43:59 +0000
Message-ID: <246771.patch.e64a39372f7e@nixpkgs.nixlore.dev>
In-Reply-To: <246771@nixpkgs.nixlore.dev>
References: <246771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246771/commits/e64a39372f7e455d8ec861a0c9eaeed81835402c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/fmtoy/default.nix | 56 ++++++++++++++----------------
 1 file changed, 27 insertions(+), 29 deletions(-)

diff --git a/pkgs/tools/audio/fmtoy/default.nix b/pkgs/tools/audio/fmtoy/default.nix
index 69a0f570d3bc..a3fe819ae759 100644
--- a/pkgs/tools/audio/fmtoy/default.nix
+++ b/pkgs/tools/audio/fmtoy/default.nix
@@ -2,71 +2,69 @@
 , lib
 , fetchFromGitHub
 , unstableGitUpdater
-, dos2unix
-, pkg-config
-, zlib
 , alsa-lib
+, libfmvoice
 , libjack2
+, pkg-config
+, zlib
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fmtoy";
-  version = "unstable-2022-12-23";
+  version = "0.0.0-unstable-2023-05-21";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "fmtoy";
-    rev = "78b61b5e9bc0c6874962dc4040456581c9999b36";
-    sha256 = "r5zbr6TCxzDiQvDsLQu/QwNfem1K4Ahaji0yIz/2yl0=";
+    rev = "2b54180d8edd0de90e2af01bf9ff303bc916e893";
+    hash = "sha256-qoMw4P+QEw4Q/wKBvFPh+WxkmOW6qH9FuFFkO2ZRrMc=";
   };
 
   postPatch = ''
-    dos2unix Makefile
-    # Don't hardcode compilers
-    sed -i -e '/CC=/d' -e '/CXX=/d' Makefile
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Remove Linux-only program & its dependencies
-    sed -i -e '/PROGS/ s/fmtoy_jack//' Makefile
+    rmdir libfmvoice
+    cp --no-preserve=all -r ${libfmvoice.src} libfmvoice
+
     substituteInPlace Makefile \
-      --replace '$(shell pkg-config alsa jack --cflags)' ""
+      --replace 'pkg-config' "$PKG_CONFIG"
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
-    dos2unix
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
   ];
 
   buildInputs = [
-    zlib
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     libjack2
+    zlib
   ];
 
   enableParallelBuilding = true;
 
+  buildFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+  ];
+
   installPhase = ''
     runHook preInstall
 
-    for prog in $(grep 'PROGS=' Makefile | cut -d= -f2-); do
-      install -Dm755 $prog $out/bin/$prog
-    done
+    install -Dm755 fmtoy_jack $out/bin/fmtoy_jack
 
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/vampirefrog/fmtoy.git";
+  passthru = {
+    updateScript = unstableGitUpdater { };
   };
 
   meta = with lib; {
+    description = "FM synthesiser based on emulated Yamaha YM chips (OPL, OPM and OPN series)";
     homepage = "https://github.com/vampirefrog/fmtoy";
-    description = "Tools for FM voices for Yamaha YM chips (OPL, OPM and OPN series)";
-    # Unclear if gpl3Only or gpl3Plus
-    # https://github.com/vampirefrog/fmtoy/issues/1
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
+    mainProgram = "fmtoy_jack";
     maintainers = with maintainers; [ OPNA2608 ];
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
-}
+})
