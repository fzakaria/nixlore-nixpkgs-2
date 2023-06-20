From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: don't die on EFI-only systems if devices != ["nodev"]
Date: Tue, 20 Jun 2023 20:31:36 +0000
Message-ID: <236027.rc1235796992@nixpkgs.nixlore.dev>
In-Reply-To: <236027.patch.53135cc8c7e8@nixpkgs.nixlore.dev>
References: <236027@nixpkgs.nixlore.dev> <236027.patch.53135cc8c7e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236027#discussion_r1235796992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -40,7 +40,7 @@ let
>        backgroundColor = f cfg.backgroundColor;
>        entryOptions = f cfg.entryOptions;
>        subEntryOptions = f cfg.subEntryOptions;
> -      grub = f grub;
> +      grub = f (if (grub.grubTarget or "") != "" then grub else "");

```suggestion
      # on none x86_64-linux like aarch64-linux grubTarget is undefined
      grub = f (if (grub.grubTarget or "") != "" then grub else "");
```
we should comment why we do this especially because you already did a nice investigation
