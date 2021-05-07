From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] Deterministic stdenv (#120775)
Date: Fri, 07 May 2021 17:59:48 +0000
Message-ID: <122068.patch.17a8c9c4bfd9@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068/commits/17a8c9c4bfd9042b92b1d07d638a3dc1157b11d4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Atemu <atemu.main@gmail.com>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13a25f865207..328358c6e90a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10320,6 +10320,9 @@ in
   gcc9Stdenv = overrideCC gccStdenv buildPackages.gcc9;
   gcc10Stdenv = overrideCC gccStdenv buildPackages.gcc10;
 
+  # This is not intended for use in nixpkgs but for providing a faster-running
+  # compiler to nixpkgs users by building gcc with reproducibility-breaking
+  # profile-guided optimizations
   fastStdenv = overrideCC gccStdenv (wrapNonDeterministicGcc gccStdenv buildPackages.gcc10);
 
   wrapCCMulti = cc:
