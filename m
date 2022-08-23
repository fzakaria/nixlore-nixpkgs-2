From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create binutils 2.38 holdback set of releases
Date: Tue, 23 Aug 2022 07:43:29 +0000
Message-ID: <187972.c1223681010@nixpkgs.nixlore.dev>
In-Reply-To: <187972@nixpkgs.nixlore.dev>
References: <187972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187972#issuecomment-1223681010
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example use case is `bpftools`:

build failure:

```
error: builder for '/nix/store/vgxg4zvgcifm80q1zmiamwkkb45fjf4m-bpftools-5.19.2.drv' failed with exit code 2;
       last 10 log lines:
       >       |             ^~~~~~~~~~~~~~~~~~~~~
       > jit_disasm.c:105:17: error: too few arguments to function 'init_disassemble_info'
       >   105 |                 init_disassemble_info(&info, stdout,
       >       |                 ^~~~~~~~~~~~~~~~~~~~~
```

Example fix:

```diff
--- a/pkgs/os-specific/linux/bpftools/default.nix
+++ b/pkgs/os-specific/linux/bpftools/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, libopcodes, libbfd, elfutils, readline
+, libopcodes_2_38, libbfd_2_38, elfutils, readline
 , linuxPackages_latest, zlib
 , python3, bison, flex
 }:
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
   inherit (linuxPackages_latest.kernel) version src;

   nativeBuildInputs = [ python3 bison flex ];
-  buildInputs = [ libopcodes libbfd elfutils zlib readline ];
+  buildInputs = [ libopcodes_2_38 libbfd_2_38 elfutils zlib readline ];

   preConfigure = ''
     patchShebangs scripts/bpf_doc.py
```
