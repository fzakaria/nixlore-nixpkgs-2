From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.system.boot.kernel: stronger constraints for kernelParam type
Date: Fri, 15 Oct 2021 21:20:28 +0000
Message-ID: <133625.rc730122661@nixpkgs.nixlore.dev>
In-Reply-To: <133625.rc730075580@nixpkgs.nixlore.dev>
References: <133625@nixpkgs.nixlore.dev> <133625.rc730075580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133625#discussion_r730122661
X-GitHub-Login: cab404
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

Final solution differs a bit, though:
```nix
''([^"[:space:]]+|"[^"]*")+''
```
