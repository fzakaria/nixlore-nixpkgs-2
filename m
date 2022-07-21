From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfssl: add patches for CVE-2022-34293 & encrypted memory improvements
Date: Thu, 21 Jul 2022 21:50:36 +0000
Message-ID: <182384.patch.9e94c6ed47d5@nixpkgs.nixlore.dev>
In-Reply-To: <182384@nixpkgs.nixlore.dev>
References: <182384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182384/commits/9e94c6ed47d527a18ea253a21401d6ace471ccbc
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these are the actionable security issues announced with 5.4.0
---
 pkgs/development/libraries/wolfssl/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
index 0ae563f8b193..8ac2c1fd1e7b 100644
--- a/pkgs/development/libraries/wolfssl/default.nix
+++ b/pkgs/development/libraries/wolfssl/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , autoreconfHook
 , openssl
 }:
@@ -16,6 +17,19 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-KteArWAgDohlqEYaNfzLPuBn6uy5ABA8vV/LRCVIPGA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-34293.patch";
+      url = "https://github.com/wolfSSL/wolfssl/commit/17d7098bf63b2716ef36a72754c7c93baacc9cee.patch";
+      sha256 = "sha256-BgBMtOdyPV94aptlpt9IvcW9eJ0hlvlgp+H8LxQ2shs=";
+    })
+    (fetchpatch {
+      name = "ecc-dh-improve-encrypted-memory-implementations.patch";
+      url = "https://github.com/wolfSSL/wolfssl/commit/3c634e1f593586ff011623dd746f5a37d5659faf.patch";
+      sha256 = "sha256-AUATjk/GIWuh+qUw21Ruzj9yzYU11wNiLvOzagkILcw=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs ./scripts
     # ocsp tests require network access
