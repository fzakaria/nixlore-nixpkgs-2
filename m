From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: 0.7.0 -> 0.8.3
Date: Fri, 15 Jul 2022 16:44:28 +0000
Message-ID: <179449.rc922338539@nixpkgs.nixlore.dev>
In-Reply-To: <179449.rc922320796@nixpkgs.nixlore.dev>
References: <179449@nixpkgs.nixlore.dev> <179449.rc922320796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179449#discussion_r922338539
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -39,34 +28,31 @@ buildGoModule rec {
> [...]
>    makeFlags = [
>      "VERSION=v${version}"
> -    "CMD_CLANG_BPF=clang-bpf"
>      # don't actually need git but the Makefile checks for it
>      "CMD_GIT=echo"
>    ];
>  
> +  NIX_CFLAGS_COMPILE = "-fno-stack-protector";

Thanks. I'll fix that
