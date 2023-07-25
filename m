From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Delenk?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm-tss2: allow disabling tests
Date: Tue, 25 Jul 2023 07:24:11 +0000
Message-ID: <245332.patch.15c139a20005@nixpkgs.nixlore.dev>
In-Reply-To: <245332@nixpkgs.nixlore.dev>
References: <245332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245332/commits/15c139a200051c6b3ef5b82bbc862b4e79dfb826
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, if you disable the check phase, tpm-tss2 will not build, as
it will still require test dependencies due to the configure flags.

This commit only adds the test configureFlags if testing is enabled.
---
 pkgs/development/libraries/tpm2-tss/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 9d7cb73cc539..4c9c8ec9676f 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -70,10 +70,11 @@ stdenv.mkDerivation rec {
       --replace 'git describe --tags --always --dirty' 'echo "${version}"'
   '';
 
-  configureFlags = lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
-    "--enable-unit"
-    "--enable-integration"
-  ];
+  preConfigure = lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) ''
+    if [ ! -z $doCheck ]; then
+      configureFlagsArray+=('--enable-unit' '--enable-integration')
+    fi
+  '';
 
   doCheck = true;
   preCheck = ''
