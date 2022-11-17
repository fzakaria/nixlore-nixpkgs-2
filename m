From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Thu, 17 Nov 2022 20:44:30 +0000
Message-ID: <201536.rc1025697545@nixpkgs.nixlore.dev>
In-Reply-To: <201536.rc1025630254@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.rc1025630254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1025697545
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -125,113 +126,119 @@ static int make_caps_ambient(const char *self_path) {
> [...]
> +
> +  return elf_header.e_shoff + (elf_header.e_shnum * elf_header.e_shentsize);
> +}
> 
> -        free(c);
> -        l *= 2;
> +
> +char* get_progname(int exe_fd) {

applied.
