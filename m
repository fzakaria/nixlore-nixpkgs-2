From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bpftrace: also build against bcc's libbpf
Date: Sat, 15 Jan 2022 07:34:32 +0000
Message-ID: <155080.patch.9ca9c6a706e3@nixpkgs.nixlore.dev>
In-Reply-To: <155080@nixpkgs.nixlore.dev>
References: <155080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155080/commits/9ca9c6a706e307e22f375335ab8f4f05dcc95d10
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bpftrace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
index abf8fb63bc35..357c0f77388f 100644
--- a/pkgs/os-specific/linux/bpftrace/default.nix
+++ b/pkgs/os-specific/linux/bpftrace/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub
 , cmake, pkg-config, flex, bison
 , llvmPackages, elfutils
-, libelf, libbfd, libbpf, libopcodes, bcc
+, libelf, libbfd, libopcodes, bcc
 , cereal, asciidoctor
 , nixosTests
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   buildInputs = with llvmPackages;
     [ llvm libclang
       elfutils libelf bcc
-      libbpf libbfd libopcodes
+      libbfd libopcodes
       cereal asciidoctor
     ];
 
