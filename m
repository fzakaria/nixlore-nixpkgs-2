From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use gcc9 for x86_32
Date: Mon, 04 Jan 2021 16:33:43 +0000
Message-ID: <108401.c754078389@nixpkgs.nixlore.dev>
In-Reply-To: <108401@nixpkgs.nixlore.dev>
References: <108401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108401#issuecomment-754078389
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignoring the warning fixes the single build
```diff
--- a/pkgs/tools/system/efivar/default.nix
+++ b/pkgs/tools/system/efivar/default.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
     "PCDIR=$(dev)/lib/pkgconfig"
   ];
 
+  NIX_CFLAGS_COMPILE = if stdenv.isi686 then "-Wno-error=stringop-truncation" else null;
+
   meta = with stdenv.lib; {
     inherit (src.meta) homepage;
     description = "Tools and library to manipulate EFI variables";
```
