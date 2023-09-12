From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] hacking
Date: Tue, 12 Sep 2023 18:29:04 +0000
Message-ID: <254801.patch.e27583cb40ed@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/e27583cb40ed1b8a57a939aef0d388db05642ebc
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/bmake.nix           | 5 +++--
 pkgs/os-specific/bsd/freebsd/make-derivation.nix | 2 +-
 pkgs/os-specific/bsd/freebsd/tsort.nix           | 5 +++++
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/bmake.nix b/pkgs/os-specific/bsd/freebsd/bmake.nix
index ad8f8f7c0f8b..faf83f3b7ad0 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake.nix
@@ -4,8 +4,9 @@ mkDerivation {
   version = "9.2";
   postPatch = ''
     # make needs this to pick up our sys make files
-    export NIX_CFLAGS_COMPILE+=" -D_PATH_DEFSYSPATH=\"$out/share/mk\""
+    export NIX_CFLAGS_COMPILE+=" -D_PATH_DEFSYSPATH=\"$out/share/mk\" -D_GNU_SOURCE"
 
+    sed -e '/unexport-env/d' -e '/opt-keep-going/d' -i contrib/bmake/unit-tests/Makefile
   '' + lib.optionalString stdenv.isDarwin ''
     substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
       --replace '-Wl,--fatal-warnings' "" \
@@ -14,6 +15,6 @@ mkDerivation {
   postInstall = ''
     make -C $BSDSRCDIR/share/mk FILESDIR=$out/share/mk install
   '';
-  extraPaths = [ "share/mk" ]
+  extraPaths = [ "share/mk" "sys/conf/newvers.sh" "sys/sys/param.h" ]
     ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "tools/build/mk";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/make-derivation.nix b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
index 0698701ea222..6b93e413c4d3 100644
--- a/pkgs/os-specific/bsd/freebsd/make-derivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
@@ -23,7 +23,7 @@ in stdenv'.mkDerivation (rec {
   nativeBuildInputs = with pkgs; with buildPackages.freebsd; [
     bsdSetupHook freebsdSetupHook
     makeMinimal
-    install tsort lorder mandoc groff #statHook
+    install tsort lorder mandoc groff #statHook # TODO remove gnugrep and coreutils
   ];
   buildInputs = compatIfNeeded;
 
diff --git a/pkgs/os-specific/bsd/freebsd/tsort.nix b/pkgs/os-specific/bsd/freebsd/tsort.nix
index b78048f1c5eb..9cb7a8229ca1 100644
--- a/pkgs/os-specific/bsd/freebsd/tsort.nix
+++ b/pkgs/os-specific/bsd/freebsd/tsort.nix
@@ -2,8 +2,13 @@
 mkDerivation {
   path = "usr.bin/tsort";
   extraPaths = ["sys/conf/newvers.sh" "sys/sys/param.h"];  # TODO this was added to fix a error which appeared but may be spurious
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "TESTSDIR=${builtins.placeholder "test"}"
+  ];
   nativeBuildInputs = with buildPackages.freebsd; [
     pkgs.bsdSetupHook freebsdSetupHook
     makeMinimal install pkgs.mandoc pkgs.groff
   ];
+  outputs = [ "out" "test" ];
 }
