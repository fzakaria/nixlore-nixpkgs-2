From: "Kaz Wesley" <kaz@lambdaverse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lesspipe: fix cross-compile
Date: Fri, 08 Oct 2021 21:31:57 +0000
Message-ID: <141028.patch.e7899496d79c@nixpkgs.nixlore.dev>
In-Reply-To: <141028@nixpkgs.nixlore.dev>
References: <141028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141028/commits/e7899496d79c8c3a208243d0386846645a0e9793
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lesspipe/default.nix                 | 10 ++++++++--
 .../misc/lesspipe/override-shell-detection.patch     | 12 ++++++++++++
 2 files changed, 20 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/misc/lesspipe/override-shell-detection.patch

diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
index 5c8a13e3c202..1ab578f609b3 100644
--- a/pkgs/tools/misc/lesspipe/default.nix
+++ b/pkgs/tools/misc/lesspipe/default.nix
@@ -1,11 +1,16 @@
-{ lib, stdenv, fetchFromGitHub, substituteAll, perl, file, ncurses }:
+{ lib, stdenv, fetchFromGitHub, substituteAll, perl, file, ncurses, runtimeShell }:
 
 stdenv.mkDerivation rec {
   pname = "lesspipe";
   version = "1.85";
 
+  nativeBuildInputs = [ perl ];
   buildInputs = [ perl ];
-  preConfigure = "patchShebangs .";
+  configurePhase = ''
+    patchShebangs --build configure
+    ./configure --prefix=$out --shell=${runtimeShell} --yes
+  '';
+  buildPhase = "patchShebangs --host .";
 
   src = fetchFromGitHub {
     owner = "wofr06";
@@ -20,6 +25,7 @@ stdenv.mkDerivation rec {
       file = "${file}/bin/file";
       tput = "${ncurses}/bin/tput";
     })
+    ./override-shell-detection.patch
   ];
 
   meta = with lib; {
diff --git a/pkgs/tools/misc/lesspipe/override-shell-detection.patch b/pkgs/tools/misc/lesspipe/override-shell-detection.patch
new file mode 100644
index 000000000000..08ef7e07b7cd
--- /dev/null
+++ b/pkgs/tools/misc/lesspipe/override-shell-detection.patch
@@ -0,0 +1,12 @@
+--- a/configure
++++ b/configure
+@@ -101,7 +101,8 @@
+ open OUT, ">lesspipe.sh.tmp";
+ my $in = 1;
+ my $anyin;
+-my $shell = check_shell_vers();
++my $shell = $opt_shell;
++print OUT "#!$shell\n";
+ # ask if syntax highlighting should be included
+ $ifsyntax = '';
+ if ($opt_yes) {
