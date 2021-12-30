From: =?utf-8?q?J=C5=8Dshin?= <git@wholezero.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secp256k1: bump revision
Date: Thu, 30 Dec 2021 04:06:07 +0000
Message-ID: <152639.patch.0d8581f03fc3@nixpkgs.nixlore.dev>
In-Reply-To: <152639@nixpkgs.nixlore.dev>
References: <152639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152639/commits/0d8581f03fc36ed7f0325858e259e651174a8ca0
X-GitHub-Login: mrdomino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been some API changes; in particular
secp256k1_schnorrsig_sign no longer takes a noncefp argument, and
secp256k1_schnorrsig_sign_custom has been added to support taking a
noncefp argument.

The specified revision is the latest upstream commit as of this commit's
date.
---
 .../manual/from_md/release-notes/rl-2205.section.xml   | 10 ++++++++++
 nixos/doc/manual/release-notes/rl-2205.section.md      |  2 ++
 pkgs/tools/security/secp256k1/default.nix              |  6 +++---
 3 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 4a68bc941860..d9a537c0c3a4 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -149,6 +149,16 @@
           migration guide</link> for more details.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>secp256k1</literal> has been upgraded to the latest
+          upstream commit. It includes some backwards-incompatible
+          changes in the schnorr signatures module; code that depends on
+          it will need to be updated to either use
+          <literal>secp256k1_schnorr_sign_custom</literal> or not pass a
+          <literal>noncefp</literal> parameter.
+        </para>
+      </listitem>
       <listitem>
         <para>
           For <literal>pkgs.python3.pkgs.ipython</literal>, its direct
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 556552723100..7203e1275503 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -53,6 +53,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The `autorestic` package has been upgraded from 1.3.0 to 1.5.0 which introduces breaking changes in config file, check [their migration guide](https://autorestic.vercel.app/migration/1.4_1.5) for more details.
 
+- `secp256k1` has been upgraded to the latest upstream commit. It includes some backwards-incompatible changes in the schnorr signatures module; code that depends on it will need to be updated to either use `secp256k1_schnorr_sign_custom` or not pass a `noncefp` parameter.
+
 - For `pkgs.python3.pkgs.ipython`, its direct dependency `pkgs.python3.pkgs.matplotlib-inline`
   (which is really an adapter to integrate matplotlib in ipython if it is installed) does
   not depend on `pkgs.python3.pkgs.matplotlib` anymore.
diff --git a/pkgs/tools/security/secp256k1/default.nix b/pkgs/tools/security/secp256k1/default.nix
index e88187f84651..b39277b8af80 100644
--- a/pkgs/tools/security/secp256k1/default.nix
+++ b/pkgs/tools/security/secp256k1/default.nix
@@ -9,13 +9,13 @@ stdenv.mkDerivation {
 
   # I can't find any version numbers, so we're just using the date of the
   # last commit.
-  version = "unstable-2021-06-06";
+  version = "unstable-2021-12-25";
 
   src = fetchFromGitHub {
     owner = "bitcoin-core";
     repo = "secp256k1";
-    rev = "7973576f6e3ab27d036a09397152b124d747f4ae";
-    sha256 = "0vjk55dv0mkph4k6bqgkykmxn05ngzvhc4rzjnvn33xzi8dzlvah";
+    rev = "39a36db94a6f733398d4eefd4e89bcaaeb063551";
+    sha256 = "1xss16608cvjaivlz7y4wzj229f1411hcbfw0lnrznl4rz4r4ah1";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
