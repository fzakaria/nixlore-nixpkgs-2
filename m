From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: use initialRamdisk and prepend the nix store squashfs
Date: Fri, 05 May 2023 12:21:40 +0000
Message-ID: <228810.rc1186027483@nixpkgs.nixlore.dev>
In-Reply-To: <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
References: <228810@nixpkgs.nixlore.dev> <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228810#discussion_r1186027483
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -19,6 +19,8 @@ with lib;
>    };
>  
>    config = {
> +    system.build.netbootRamdisk = lib.warn "`system.build.netbootRamdisk` was a special initrd for netbooting, it is not necessary to use it as `system.build.initialRamdisk` contains everything you need now and is standard across nixpkgs.";

```
nix-repl> (nixos { imports = [ src/nixpkgs/nixos/modules/installer/netboot/netboot.nix ]; }).config.system.build.netbootRamdisk
«primop-app»
```

```suggestion
    system.build.netbootRamdisk = lib.warn "`system.build.netbootRamdisk` was a special initrd for netbooting, it is not necessary to use it as `system.build.initialRamdisk` contains everything you need now and is standard across nixpkgs." config.system.build.initialRamdisk;
```
