From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] diffoscope: format
Date: Tue, 04 Jul 2023 18:25:13 +0000
Message-ID: <241538.patch.9a1932ba066d@nixpkgs.nixlore.dev>
In-Reply-To: <241538@nixpkgs.nixlore.dev>
References: <241538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241538/commits/9a1932ba066d9a694c084c98eaaa737f8294c2d5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/diffoscope/default.nix | 96 +++++++++++++-------------
 1 file changed, 47 insertions(+), 49 deletions(-)

diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 9c8e33d182de..7a3000563435 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -155,8 +155,7 @@ python3.pkgs.buildPythonApplication rec {
     xz
     zip
     zstd
-  ]
-  ++ (with python3.pkgs; [
+  ] ++ (with python3.pkgs; [
     argcomplete
     debian
     defusedxml
@@ -169,54 +168,53 @@ python3.pkgs.buildPythonApplication rec {
     pyxattr
     rpm
     tlsh
+  ]) ++ lib.optionals enableBloat ([
+    abootimg
+    apksigcopier
+    apksigner
+    cbfstool
+    colord
+    enjarify
+    ffmpeg
+    fpc
+    ghc
+    ghostscriptX
+    giflib
+    gnumeric
+    gnupg
+    hdf5
+    imagemagick
+    jdk
+    libcaca
+    llvm
+    mono
+    ocaml
+    odt2txt
+    oggvideotools
+    openssh
+    pdftk
+    poppler_utils
+    procyon
+    qemu
+    R
+    radare2
+    tcpdump
+    ubootTools
+    wabt
+    xmlbeans
+  ] ++ (with python3.pkgs; [
+    androguard
+    binwalk
+    guestfs
+    h5py
+    pdfminer-six
   ])
-  ++ lib.optionals enableBloat (
-    [
-      abootimg
-      apksigcopier
-      apksigner
-      cbfstool
-      colord
-      enjarify
-      ffmpeg
-      fpc
-      ghc
-      ghostscriptX
-      giflib
-      gnupg
-      hdf5
-      imagemagick
-      jdk
-      libcaca
-      llvm
-      mono
-      ocaml
-      odt2txt
-      openssh
-      pdftk
-      poppler_utils
-      procyon
-      qemu
-      R
-      radare2
-      tcpdump
-      ubootTools
-      wabt
-      xmlbeans
-    ]
-    ++ (with python3.pkgs; [
-      androguard
-      binwalk
-      guestfs
-      h5py
-      pdfminer-six
-    ])
-    # oggvideotools is broken on Darwin, please put it back when it will be fixed?
-    ++ lib.optionals stdenv.isLinux [ oggvideotools ]
-    # This doesn't work on aarch64-darwin
-    ++ lib.optionals (stdenv.hostPlatform != "aarch64-darwin") [ gnumeric ]
-    # apktool depend on build-tools which requires Android SDK acceptance, therefore, the whole thing is unfree
-    ++ lib.optionals enableUnfree [ apktool ]
+  # oggvideotools is broken on Darwin, please put it back when it will be fixed?
+  ++ lib.optionals stdenv.isLinux [ oggvideotools ]
+  # This doesn't work on aarch64-darwin
+  ++ lib.optionals (stdenv.hostPlatform != "aarch64-darwin") [ gnumeric ]
+  # apktool depend on build-tools which requires Android SDK acceptance, therefore, the whole thing is unfree
+  ++ lib.optionals enableUnfree [ apktool ]
   ));
 
   nativeCheckInputs = with python3.pkgs; [
