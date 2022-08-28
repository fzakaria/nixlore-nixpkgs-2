From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] erlang*: use matching openssl version for each release
Date: Sun, 28 Aug 2022 13:31:04 +0000
Message-ID: <188631.patch.e51d2c271567@nixpkgs.nixlore.dev>
In-Reply-To: <188631@nixpkgs.nixlore.dev>
References: <188631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188631/commits/e51d2c27156721c47842429dc824ec39fc094321
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/beam-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 714873775269..9cd28546dd40 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -1,4 +1,5 @@
 { beam, callPackage, wxGTK30, buildPackages, stdenv
+, openssl_1_1
 , wxSupport ? true
 , systemdSupport ? stdenv.isLinux
 }:
@@ -51,6 +52,7 @@ with beam; {
 
     # R23
     erlangR23 = lib.callErlang ../development/interpreters/erlang/R23.nix {
+      openssl = openssl_1_1;
       wxGTK = wxGTK30;
       # Can be enabled since the bug has been fixed in https://github.com/erlang/otp/pull/2508
       parallelBuild = true;
@@ -66,6 +68,7 @@ with beam; {
 
     # R22
     erlangR22 = lib.callErlang ../development/interpreters/erlang/R22.nix {
+      openssl = openssl_1_1;
       wxGTK = wxGTK30;
       # Can be enabled since the bug has been fixed in https://github.com/erlang/otp/pull/2508
       parallelBuild = true;
@@ -81,6 +84,7 @@ with beam; {
 
     # R21
     erlangR21 = lib.callErlang ../development/interpreters/erlang/R21.nix {
+      openssl = openssl_1_1;
       wxGTK = wxGTK30;
       autoconf = buildPackages.autoconf269;
       inherit wxSupport systemdSupport;
