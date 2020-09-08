From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrbk: Improve package
Date: Tue, 08 Sep 2020 18:43:37 +0000
Message-ID: <97465.patch.547b38233643@nixpkgs.nixlore.dev>
In-Reply-To: <97465@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465/commits/547b3823364384a9e1f42955351fff7c03b34ca7
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * Use asciidoc from buildPackages, eases cross-platform builds
 * Add bash to buildDeps for patchShebangs to apply it
 * Fix wrapProgram shebang in cross-platform builds
 * Add specific deps for btrbk and ssh filter script to PATH
---
 pkgs/tools/backup/btrbk/default.nix | 37 ++++++++++++++++++++---------
 pkgs/top-level/all-packages.nix     |  4 +---
 2 files changed, 27 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
index 6e450b11aa2b..c91abd166139 100644
--- a/pkgs/tools/backup/btrbk/default.nix
+++ b/pkgs/tools/backup/btrbk/default.nix
@@ -1,5 +1,17 @@
-{ stdenv, fetchurl, coreutils, bash, btrfs-progs, openssh, perl, perlPackages
-, util-linux, asciidoc, asciidoctor, mbuffer, makeWrapper }:
+{ stdenv
+, fetchurl
+, coreutils
+, bash
+, btrfs-progs
+, openssh
+, perl
+, perlPackages
+, mbuffer
+, makeWrapper
+, buildPackages
+, logger
+, sudo
+}:
 
 stdenv.mkDerivation rec {
   pname = "btrbk";
@@ -10,9 +22,9 @@ stdenv.mkDerivation rec {
     sha256 = "153inyvvnl17hq1w3nsa783havznaykdam2yrj775bmi2wg6fvwn";
   };
 
-  nativeBuildInputs = [ asciidoc asciidoctor makeWrapper ];
+  nativeBuildInputs = [ buildPackages.asciidoc buildPackages.asciidoctor makeWrapper ];
 
-  buildInputs = with perlPackages; [ perl DateCalc ];
+  buildInputs = [ bash ] ++ (with perlPackages; [ perl DateCalc ]);
 
   preInstall = ''
     for f in $(find . -name Makefile); do
@@ -29,24 +41,27 @@ stdenv.mkDerivation rec {
       --replace "/bin/date" "${coreutils}/bin/date" \
       --replace "/bin/echo" "${coreutils}/bin/echo" \
       --replace '$btrbk' 'btrbk'
-
-    # Fix SSH filter script
-    sed -i '/^export PATH/d' ssh_filter_btrbk.sh
-    substituteInPlace ssh_filter_btrbk.sh --replace logger ${util-linux}/bin/logger
   '';
 
   preFixup = ''
     wrapProgram $out/sbin/btrbk \
       --set PERL5LIB $PERL5LIB \
       --prefix PATH ':' "${stdenv.lib.makeBinPath [ btrfs-progs bash mbuffer openssh ]}"
+    substituteInPlace $out/sbin/btrbk --replace "${buildPackages.bash}" "${bash}"
+
+    # Fix SSH filter script
+    sed -i '/^export PATH/d' $out/share/btrbk/scripts/ssh_filter_btrbk.sh
+    wrapProgram $out/share/btrbk/scripts/ssh_filter_btrbk.sh \
+        --prefix PATH ':' "${stdenv.lib.makeBinPath [ btrfs-progs bash coreutils logger sudo ]}"
+    substituteInPlace $out/share/btrbk/scripts/ssh_filter_btrbk.sh --replace "${buildPackages.bash}" "${bash}"
   '';
 
   meta = with stdenv.lib; {
     description = "A backup tool for btrfs subvolumes";
     homepage = "https://digint.ch/btrbk";
-    license = licenses.gpl3;
+    changelog = "https://digint.ch/download/btrbk/releases/ChangeLog";
+    license = licenses.gpl3Only;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ asymmetric ];
-    inherit version;
+    maintainers = with maintainers; [ asymmetric kampka ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42b6c9d60268..acdfcc4f9304 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1671,9 +1671,7 @@ in
 
   btrfs-progs = callPackage ../tools/filesystems/btrfs-progs { };
 
-  btrbk = callPackage ../tools/backup/btrbk {
-    asciidoc = asciidoc-full;
-  };
+  btrbk = callPackage ../tools/backup/btrbk { };
 
   buildpack = callPackage ../development/tools/buildpack { };
 
