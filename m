From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfido2: add option to disable pcsclite
Date: Wed, 26 Oct 2022 01:31:34 +0000
Message-ID: <197814.patch.de90412939ae@nixpkgs.nixlore.dev>
In-Reply-To: <197814@nixpkgs.nixlore.dev>
References: <197814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197814/commits/de90412939ae661d50c9a0f4aab86bd29abe88cd
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiling pcsclite is slow and has been historically troublesome,
and it covers a rare use case in a common library. Add an option to
easily disable it when desired.
---
 pkgs/development/libraries/libfido2/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libfido2/default.nix b/pkgs/development/libraries/libfido2/default.nix
index 04b2c0af9512..92e907024f22 100644
--- a/pkgs/development/libraries/libfido2/default.nix
+++ b/pkgs/development/libraries/libfido2/default.nix
@@ -8,6 +8,7 @@
 , openssl
 , udev
 , zlib
+, withPcsclite ? true
 , pcsclite
 }:
 
@@ -25,7 +26,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libcbor zlib ]
     ++ lib.optionals stdenv.isDarwin [ hidapi ]
-    ++ lib.optionals stdenv.isLinux [ udev pcsclite ];
+    ++ lib.optionals stdenv.isLinux [ udev ]
+    ++ lib.optionals (stdenv.isLinux && withPcsclite) [ pcsclite ];
 
   propagatedBuildInputs = [ openssl ];
 
@@ -38,6 +40,7 @@ stdenv.mkDerivation rec {
     "-DUSE_HIDAPI=1"
   ] ++ lib.optionals stdenv.isLinux [
     "-DNFC_LINUX=1"
+  ] ++ lib.optionals (stdenv.isLinux && withPcsclite) [
     "-DUSE_PCSC=1"
   ];
 
