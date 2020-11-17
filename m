From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Tue, 17 Nov 2020 18:34:56 +0000
Message-ID: <102503.rc525394890@nixpkgs.nixlore.dev>
In-Reply-To: <102503.rc525394081@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev> <102503.rc525394081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#discussion_r525394890
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/remarkable-linker.patch b/pkgs/development/tools/misc/binutils/remarkable-linker.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/bfd/elf32-arm.c
> ++++ b/bfd/elf32-arm.c
> +@@ -2260,7 +2260,7 @@ typedef unsigned short int insn16;
> + 
> + /* The name of the dynamic interpreter.  This is put in the .interp
> +    section.  */
> +-#define ELF_DYNAMIC_INTERPRETER     "/usr/lib/ld.so.1"
> ++#define ELF_DYNAMIC_INTERPRETER     "/lib/ld-linux-armhf.so.3"

We override the interpreter with flags anyways, I'm pretty sure
