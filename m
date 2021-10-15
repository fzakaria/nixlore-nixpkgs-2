From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.system.boot.kernel: stronger constraints for kernelParam type
Date: Fri, 15 Oct 2021 20:01:28 +0000
Message-ID: <133625.rc730085059@nixpkgs.nixlore.dev>
In-Reply-To: <133625.rc730075580@nixpkgs.nixlore.dev>
References: <133625@nixpkgs.nixlore.dev> <133625.rc730075580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133625#discussion_r730085059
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
> +      type = types.listOf (types.strMatching ''([^"[:space:]]*|"[^"]*")*'' // {

oh, it will *work* as it is! it just won't reject empty parameter strings (which would be ignored later anyway) and might cause extra computation to reject a parameter. (also it will accept consecutive quoted strings, which the kernel would smash together into a single argument anyway so why even allow them there?)
