From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.system.boot.kernel: stronger constraints for kernelParam type
Date: Thu, 12 Aug 2021 15:28:29 +0000
Message-ID: <133625.rc687842549@nixpkgs.nixlore.dev>
In-Reply-To: <133625.patch.a868222d6504@nixpkgs.nixlore.dev>
References: <133625@nixpkgs.nixlore.dev> <133625.patch.a868222d6504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133625#discussion_r687842549
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -83,7 +83,10 @@ in
>      };
>  
>      boot.kernelParams = mkOption {
> -      type = types.listOf types.str;
> +      type = types.listOf (types.strMatching ''([^" ]*|"[^"]*")*'' // {

this should check for all code points `isspace()` detects as spaces. maybe for all spaces in general, better to be a little overzealous in having people add quotes than create bad command lines
