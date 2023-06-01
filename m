From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.TextBibTeX: always install libbtparse.so to /lib instead of /lib64
Date: Thu, 01 Jun 2023 08:33:51 +0000
Message-ID: <235347.patch.d9bf21544e26@nixpkgs.nixlore.dev>
In-Reply-To: <235347@nixpkgs.nixlore.dev>
References: <235347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235347/commits/d9bf21544e2623d6ab512739ddebbf3f5b7f1668
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/TextBibTeX-use-lib-on-aarch64.patch  | 11 -----------
 .../development/perl-modules/TextBibTeX-use-lib.patch | 11 +++++++++++
 pkgs/top-level/perl-packages.nix                      |  4 ++--
 3 files changed, 13 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch
 create mode 100644 pkgs/development/perl-modules/TextBibTeX-use-lib.patch

diff --git a/pkgs/development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch b/pkgs/development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch
deleted file mode 100644
index 42fa3728680b..000000000000
--- a/pkgs/development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/Build.PL
-+++ b/Build.PL
-@@ -88,7 +88,7 @@ if ( $^O =~ /mswin32/i ) {
-     }
- }
- else {
--    if ( $Config{archname} =~ /^x86_64|^ppc64|^s390x|^aarch64|^riscv64/ ) {
-+    if ( $Config{archname} =~ /^x86_64|^ppc64|^s390x|^riscv64/ ) {
-         $libdir =~ s/\bbin\b/lib64/;
-         if ( !-d $libdir ) {
-             my $test = $libdir;
diff --git a/pkgs/development/perl-modules/TextBibTeX-use-lib.patch b/pkgs/development/perl-modules/TextBibTeX-use-lib.patch
new file mode 100644
index 000000000000..e5490ad6f118
--- /dev/null
+++ b/pkgs/development/perl-modules/TextBibTeX-use-lib.patch
@@ -0,0 +1,11 @@
+--- a/Build.PL
++++ b/Build.PL
+@@ -88,7 +88,7 @@ if ( $^O =~ /mswin32/i ) {
+     }
+ }
+ else {
+-    if ( $Config{archname} =~ /^x86_64|^ppc64|^s390x|^aarch64|^riscv64/ ) {
++    if ( 0 ) {
+         $libdir =~ s/\bbin\b/lib64/;
+         if ( !-d $libdir ) {
+             my $test = $libdir;
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d1f818679289..401a5f9705af 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25171,8 +25171,8 @@ with self; {
       url = "mirror://cpan/authors/id/A/AM/AMBS/Text-BibTeX-0.88.tar.gz";
       hash = "sha256-sBRYbmi9vK+wos+gQB6woE6l3oxNW8Nt0Pf66ras9Cw=";
     };
-    # libbtparse.so: cannot open shared object file (aarch64 only)
-    patches = [ ../development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch ];
+    # libbtparse.so: cannot open shared object file
+    patches = [ ../development/perl-modules/TextBibTeX-use-lib.patch ];
     perlPreHook = "export LD=$CC";
     perlPostHook = lib.optionalString stdenv.isDarwin ''
       oldPath="$(pwd)/btparse/src/libbtparse.dylib"
