From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix /etc/ld-nix.so.preload sharing
Date: Tue, 25 Aug 2020 15:42:36 +0000
Message-ID: <96289.rc476548515@nixpkgs.nixlore.dev>
In-Reply-To: <96289.patch.64673bba0e49@nixpkgs.nixlore.dev>
References: <96289@nixpkgs.nixlore.dev> <96289.patch.64673bba0e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96289#discussion_r476548515
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
> @@ -84,7 +84,9 @@ in
>    };
>  
>    config = mkIf (cfg.provider != "libc") {
> -    environment.etc."ld-nix.so.preload".text = ''
> +    # See comment in pkgs/development/libraries/glibc/common.nix
> +    # for an explanation about the name of this file.
> +    environment.etc."ld-nix.${pkgs.glibc.src.outputHash}.so.preload".text = ''

Perhaps just change target, so this attr has a predictable name?
