From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] z80: use newlib as libc
Date: Thu, 29 Oct 2020 05:07:01 +0000
Message-ID: <101993.patch.edefbd5cd39e@nixpkgs.nixlore.dev>
In-Reply-To: <101993@nixpkgs.nixlore.dev>
References: <101993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101993/commits/edefbd5cd39e2ef571d526596182e9b5448b0539
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix                      |  1 +
 .../bintools-wrapper/default.nix              |  6 ++
 pkgs/development/compilers/z88dk/default.nix  | 10 +++
 pkgs/development/misc/z80/newlib/newlib.nix   | 65 +++++++++++++++++++
 .../tools/misc/binutils/default.nix           | 10 ++-
 pkgs/top-level/all-packages.nix               |  3 +-
 6 files changed, 93 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/misc/z80/newlib/newlib.nix

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 5267c06c4086..7f9a5124972d 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -120,6 +120,7 @@ rec {
 
   z80 = {
     config = "z80";
+    libc = "newlib";
   };
 
   vc4 = {
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 4a524c666b92..deccd1df3a51 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -305,6 +305,12 @@ stdenv.mkDerivation {
       done
     ''
 
+    + optionalString (libc != null && targetPlatform.isZ80) ''
+      for isa in z80; do
+        echo "-L${getLib libc}/z80/lib/$isa" >> $out/nix-support/libc-cflags
+      done
+    ''
+
     + ''
       for flags in "$out/nix-support"/*flags*; do
         substituteInPlace "$flags" --replace $'\n' ' '
diff --git a/pkgs/development/compilers/z88dk/default.nix b/pkgs/development/compilers/z88dk/default.nix
index a76e57a08078..b4a0db3147ca 100644
--- a/pkgs/development/compilers/z88dk/default.nix
+++ b/pkgs/development/compilers/z88dk/default.nix
@@ -43,10 +43,20 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ which makeWrapper unzip ];
   buildInputs = [ libxml2 m4 uthash ];
 
+  postInstall = ''
+    wrapProgram $out/bin/zcc --set CC ${placeholder "out"}/bin/zcc
+  '';
+
   preInstall = ''
     mkdir -p $out/{bin,share}
   '';
 
+  passthru = {
+    incdir = "/${stdenv.targetPlatform.config}/include";
+    libdir = "/${stdenv.targetPlatform.config}/lib";
+    isGNU = true;
+  };
+
   installTargets = [ "libs" "install" ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/misc/z80/newlib/newlib.nix b/pkgs/development/misc/z80/newlib/newlib.nix
new file mode 100644
index 000000000000..220a20460ed7
--- /dev/null
+++ b/pkgs/development/misc/z80/newlib/newlib.nix
@@ -0,0 +1,65 @@
+{ fetchFromGitHub, stdenv, makeWrapper, unzip, libxml2, m4, uthash, which, crossLibcStdenv }:
+
+crossLibcStdenv.mkDerivation rec {
+  pname = "z88dk-unstable";
+  version = "2020-01-27";
+
+  src = fetchFromGitHub {
+    owner = "z88dk";
+    repo  = "z88dk";
+    rev = "efdd07c2e2229cac7cfef97ec01f478004846e39";
+    sha256 = "0jcks5ygp256lmzmllffp4yb38cxjgdyqnnimkj4s65095cfasyb";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    # we dont rely on build.sh :
+    export PATH="$PWD/bin:$PATH" # needed to have zcc in testsuite
+    export ZCCCFG=$PWD/lib/config/
+    # we don't want to build zsdcc since it required network (svn)
+    # we test in checkPhase
+    substituteInPlace Makefile \
+      --replace 'testsuite bin/z88dk-lib$(EXESUFFIX)' 'bin/z88dk-lib$(EXESUFFIX)'\
+      --replace 'ALL_EXT = bin/zsdcc$(EXESUFFIX)' 'ALL_EXT ='
+  '';
+
+  checkPhase = ''
+    make testsuite
+  '';
+  #failed on Issue_1105_function_pointer_calls
+  doCheck = stdenv.hostPlatform.system != "aarch64-linux";
+
+  #_FORTIFY_SOURCE requires compiling with optimization (-O)
+  NIX_CFLAGS_COMPILE = "-O";
+
+  short_rev = builtins.substring 0 7 src.rev;
+  makeFlags = [
+    "git_rev=${short_rev}"
+    "version=${version}"
+    "prefix=$(out)"
+    "git_count=0"
+  ];
+
+  nativeBuildInputs = [ which makeWrapper unzip ];
+  buildInputs = [ libxml2 m4 uthash ];
+
+  preInstall = ''
+    mkdir -p $out/{bin,share}
+  '';
+
+  passthru = {
+    incdir = "/${stdenv.targetPlatform.config}/include";
+    libdir = "/${stdenv.targetPlatform.config}/lib";
+    isGNU = true;
+  };
+
+  installTargets = [ "libs" "install" ];
+
+  meta = with stdenv.lib; {
+    homepage    = "https://www.z88dk.org";
+    description = "z80 Development Kit";
+    license     = licenses.clArtistic;
+    maintainers = [ maintainers.genesis ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index b352e63a27cc..2cd970c864fc 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -33,6 +33,13 @@ let
     rev = "708acc851880dbeda1dd18aca4fd0a95b2573b36";
     sha256 = "1kdrz6fki55lm15rwwamn74fnqpy0zlafsida2zymk76n3656c63";
   };
+
+  z80-binutils-src = fetchFromGitHub {
+    owner = "atsidaev";
+    repo = "binutils-z80";
+    rev = "2f1482029bbf8793b9d1341509557d00ad4070c6";
+    sha256 = "1kdrz6fki55l005rwwamn74fnqpy0zlafsida2zymk76n3656c63";
+  };
   # HACK to ensure that we preserve source from bootstrap binutils to not rebuild LLVM
   normal-src = stdenv.__bootPackages.binutils-unwrapped.src or (fetchurl {
     url = "mirror://gnu/binutils/${basename}-${version}.tar.bz2";
@@ -44,7 +51,8 @@ stdenv.mkDerivation {
   pname = targetPrefix + basename;
   inherit version;
 
-  src = if stdenv.targetPlatform.isVc4 then vc4-binutils-src else normal-src;
+  src = if stdenv.targetPlatform.isVc4 then vc4-binutils-src else
+        if stdenv.targetPlatform.isZ80 then z80-binutils-src else normal-src;
 
   patches = [
     # Make binutils output deterministic by default.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff0df681755b..ac7b707d6920 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10539,6 +10539,7 @@ in
 
   xidel = callPackage ../tools/text/xidel { };
 
+  z80-newlib = callPackage ../development/misc/z80/newlib { };
 
   ### DEVELOPMENT / TOOLS
 
@@ -12686,7 +12687,7 @@ in
     else if name == "bionic" then targetPackages.bionic or bionic
     else if name == "uclibc" then targetPackages.uclibcCross or uclibcCross
     else if name == "avrlibc" then targetPackages.avrlibcCross or avrlibcCross
-    else if name == "newlib" && stdenv.targetPlatform.isZ80 then targetPackages.z88dk or z88dk
+    else if name == "newlib" && stdenv.targetPlatform.isZ80 then targetPackages.z80-newlib or z80-newlib
     else if name == "newlib" && stdenv.targetPlatform.isMsp430 then targetPackages.msp430NewlibCross or msp430NewlibCross
     else if name == "newlib" && stdenv.targetPlatform.isVc4 then targetPackages.vc4-newlib or vc4-newlib
     else if name == "newlib" then targetPackages.newlibCross or newlibCross
