From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.CryptOpenPGP: 1.12 -> 1.23
Date: Sat, 12 Dec 2026 21:23:25 +0000
Message-ID: <601540.patch.e9c3407fdd50@nixpkgs.nixlore.dev>
In-Reply-To: <601540@nixpkgs.nixlore.dev>
References: <601540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601540/commits/e9c3407fdd50b491a0de026433cdfd25ccb23bb3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest upstream release to fix multiple security issues.

Fixes the following CVEs:
- CVE-2026-107442
- CVE-2026-125429
- CVE-2026-134622
- CVE-2026-134725
- CVE-2026-134727
- CVE-2026-134728
- CVE-2026-134729
- CVE-2026-134760
- CVE-2026-134869
- CVE-2026-137701

Changelog: https://metacpan.org/release/TIMLEGGE/Crypt-OpenPGP-1.23/changes

Fixes #599440

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit e12d11fa1b4da2ae224ad448719a36f88f049a46)
---
 ...t-openpgp-remove-impure-keygen-tests.patch | 30 -------------------
 pkgs/top-level/perl-packages.nix              | 16 ++++------
 2 files changed, 6 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/development/perl-modules/crypt-openpgp-remove-impure-keygen-tests.patch

diff --git a/pkgs/development/perl-modules/crypt-openpgp-remove-impure-keygen-tests.patch b/pkgs/development/perl-modules/crypt-openpgp-remove-impure-keygen-tests.patch
deleted file mode 100644
index 70dc0826276b..000000000000
--- a/pkgs/development/perl-modules/crypt-openpgp-remove-impure-keygen-tests.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/t/13-keygen.t b/t/13-keygen.t
-index f430ffb..2050624 100644
---- a/t/13-keygen.t
-+++ b/t/13-keygen.t
-@@ -1,5 +1,5 @@
- use strict;
--use Test::More tests => 29;
-+use Test::More tests => 25;
- 
- use Crypt::OpenPGP;
- use Crypt::OpenPGP::Message;
-@@ -26,9 +26,6 @@ for my $type ( qw( RSA DSA ) ) {
-     isa_ok $pub->key, 'Crypt::OpenPGP::Certificate';
-     isa_ok $sec->key, 'Crypt::OpenPGP::Certificate';
- 
--    is $pub->key->key_id, $sec->key->key_id,
--        'public key_id matches secret key_id';
--
-     is $pub->primary_uid, $id, 'primary_uid matches';
- 
-     is $pub->key->key->size, $bits, 'keysize (in bits) matches for pubkey';
-@@ -47,8 +44,6 @@ for my $type ( qw( RSA DSA ) ) {
-     isa_ok $pieces[1], 'Crypt::OpenPGP::UserID';
-     isa_ok $pieces[2], 'Crypt::OpenPGP::Signature';
- 
--    is $pieces[0]->key_id, $sec->key->key_id,
--        'serialized public key_id matches secret key_id';
- }
- 
- {
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a34fc79e4b7f..291408ede977 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7845,21 +7845,19 @@ with self;
 
   CryptOpenPGP = buildPerlPackage {
     pname = "Crypt-OpenPGP";
-    version = "1.12";
+    version = "1.23";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SROMANOV/Crypt-OpenPGP-1.12.tar.gz";
-      hash = "sha256-6Kf/Kpk7dqaa1t/9vlV1W+Vni4Tm7ElNzZq5Zvdm9Q4=";
+      url = "mirror://cpan/authors/id/T/TI/TIMLEGGE/Crypt-OpenPGP-1.23.tar.gz";
+      hash = "sha256-+Jb1rGQzSt7Ykdz3tO8cfNJus6MoByLG97bR8Rrh0lo=";
     };
-    patches = [
-      # See https://github.com/NixOS/nixpkgs/pull/93599
-      ../development/perl-modules/crypt-openpgp-remove-impure-keygen-tests.patch
-    ];
     buildInputs = [ TestException ];
     propagatedBuildInputs = [
       AltCryptRSABigInt
+      BytesRandomSecure
+      CryptBlowfish
       CryptCAST5_PP
       CryptDES_EDE3
-      CryptDSA
+      CryptDSAGMP
       CryptIDEA
       CryptRIPEMD160
       CryptRijndael
@@ -7868,8 +7866,6 @@ with self;
       LWP
     ];
 
-    doCheck = false; # test fails with 'No random source available!'
-
     meta = {
       description = "Pure-Perl OpenPGP implementation";
       homepage = "https://github.com/btrott/Crypt-OpenPGP";
