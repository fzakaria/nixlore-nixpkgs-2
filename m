From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.system.boot.kernel: stronger constraints for kernelParam type
Date: Fri, 15 Oct 2021 19:11:54 +0000
Message-ID: <133625.rc730060096@nixpkgs.nixlore.dev>
In-Reply-To: <133625.patch.a868222d6504@nixpkgs.nixlore.dev>
References: <133625@nixpkgs.nixlore.dev> <133625.patch.a868222d6504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133625#discussion_r730060096
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -83,7 +83,10 @@ in
>      };
>  
>      boot.kernelParams = mkOption {
> -      type = types.listOf types.str;
> +      type = types.listOf (types.strMatching ''([^"[:space:]]*|"[^"]*")*'' // {

Can you give me a nix expression or something I can use to test this regex? The way I am mentally parsing it, it doesn't look exactly correct, and running it through ripgrep seems to just match everything I throw at it.
