From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosign: apply patch for CVE-2022-35929
Date: Wed, 17 Aug 2022 07:20:52 +0000
Message-ID: <187071.patch.35af078dc82e@nixpkgs.nixlore.dev>
In-Reply-To: <187071@nixpkgs.nixlore.dev>
References: <187071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187071/commits/35af078dc82e4eb05a4f1341cb98c277aece0208
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cosign/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
index b4d33a172916..5cb6feed4c6a 100644
--- a/pkgs/tools/security/cosign/default.nix
+++ b/pkgs/tools/security/cosign/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildGoModule, fetchFromGitHub, pcsclite, pkg-config, installShellFiles, PCSC, pivKeySupport ? true, pkcs11Support ? true }:
+{ stdenv, lib, buildGoModule, fetchFromGitHub, fetchpatch, pcsclite, pkg-config, installShellFiles, PCSC, pivKeySupport ? true, pkcs11Support ? true }:
 
 buildGoModule rec {
   pname = "cosign";
@@ -11,6 +11,14 @@ buildGoModule rec {
     sha256 = "sha256-9zA50tnUWR8dglPvMagiGcJDkPHs7yXuqYV2jnRdWqA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-35929.patch";
+      url = "https://github.com/sigstore/cosign/commit/c5fda01a8ff33ca981f45a9f13e7fb6bd2080b94.patch";
+      sha256 = "sha256-lTphuJp8j2W/3gNtXvfoQeqgdpMWVi5M04jA1UczxmA=";
+    })
+  ];
+
   buildInputs = lib.optional (stdenv.isLinux && pivKeySupport) (lib.getDev pcsclite)
     ++ lib.optionals (stdenv.isDarwin && pivKeySupport) [ PCSC ];
 
