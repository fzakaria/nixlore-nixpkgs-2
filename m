From: "iliana" <iliana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: don't die on EFI-only systems if devices != ["nodev"]
Date: Sun, 25 Jun 2023 17:47:15 +0000
Message-ID: <236027.rc1241253103@nixpkgs.nixlore.dev>
In-Reply-To: <236027.rc1235796992@nixpkgs.nixlore.dev>
References: <236027@nixpkgs.nixlore.dev> <236027.rc1235796992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236027#discussion_r1241253103
X-GitHub-Login: iliana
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

Thanks for the suggestion; I added a comment.
