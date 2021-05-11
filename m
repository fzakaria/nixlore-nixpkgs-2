From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] [ZHF] perlPackages.TextBibTeX: use lib instead of lib64 on aarch64
Date: Tue, 11 May 2021 10:37:08 +0000
Message-ID: <122567.patch.1e0c1c8ce1b4@nixpkgs.nixlore.dev>
In-Reply-To: <122567@nixpkgs.nixlore.dev>
References: <122567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122567/commits/1e0c1c8ce1b4223d776cef037219cfa1f65c5d81
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/TextBibTeX-use-lib-on-aarch64.patch  | 11 +++++++++++
 pkgs/top-level/perl-packages.nix                      |  7 +++++--
 2 files changed, 16 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch

diff --git a/pkgs/development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch b/pkgs/development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch
new file mode 100644
index 000000000000..42fa3728680b
--- /dev/null
+++ b/pkgs/development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch
@@ -0,0 +1,11 @@
+--- a/Build.PL
++++ b/Build.PL
+@@ -88,7 +88,7 @@ if ( $^O =~ /mswin32/i ) {
+     }
+ }
+ else {
+-    if ( $Config{archname} =~ /^x86_64|^ppc64|^s390x|^aarch64|^riscv64/ ) {
++    if ( $Config{archname} =~ /^x86_64|^ppc64|^s390x|^riscv64/ ) {
+         $libdir =~ s/\bbin\b/lib64/;
+         if ( !-d $libdir ) {
+             my $test = $libdir;
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ae318b1d3f93..d8a494857f9c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21779,7 +21779,7 @@ let
     };
   };
 
-  TextBibTeX = buildPerlModule {
+  TextBibTeX = buildPerlModule ({
     pname = "Text-BibTeX";
     version = "0.88";
     buildInputs = [ CaptureTiny ConfigAutoConf ExtUtilsLibBuilder ];
@@ -21802,7 +21802,10 @@ let
       description = "Interface to read and parse BibTeX files";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
-  };
+  } // lib.optionalAttrs stdenv.isAarch64 {
+    # libbtparse.so: cannot open shared object file (aarch64 only)
+    patches = [ ../development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch ];
+  });
 
   TextBrew = buildPerlPackage {
     pname = "Text-Brew";
