From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: use initialRamdisk and prepend the nix store squashfs
Date: Sun, 30 Apr 2023 22:46:38 +0000
Message-ID: <228810.rc1181309442@nixpkgs.nixlore.dev>
In-Reply-To: <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
References: <228810@nixpkgs.nixlore.dev> <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228810#discussion_r1181309442
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -18,6 +18,10 @@ with lib;
>  
>    };
>  
> +  imports = [
> +     (mkRemovedOptionModule [ "system" "build" "netbootRamdisk" ] "`system.build.netbootRamdisk` was a special initrd for netbooting, it is not necessary to use it as `system.build.initialRamdisk` contains everything you need now and is standard across nixpkgs.")

```
% nix-build -A netboot.x86_64-linux nixos/release.nix
error: evaluation aborted with the following error message: 'cannot find attribute `system.build.netbootRamdisk''
```

This happens because `system.build` in an option, so you can't nest another option under it like this.

Maybe the thing to do is just something like this? I haven't tested:

```nix
  system.build.netbootRamdisk = lib.warn "…";
```
