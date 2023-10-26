From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Thu, 26 Oct 2023 18:55:49 +0000
Message-ID: <257525.rc1373669040@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1373669040
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -41,10 +41,17 @@ let
> [...]
> +      withClevis = config.boot.initrd.clevis.enable && (hasAttr firstDevice config.boot.initrd.clevis.devices);
>      in
> -      ''
> -        tryUnlock ${name} ${firstDevice}
> -      '';
> +    if withClevis then ''
> +      if clevis decrypt < /etc/clevis/${firstDevice}.jwe | bcachefs unlock ${firstDevice}; then
> +        printf "unlocked ${name} using clevis\n"; else

This is weird formatting. `else` should just be on  a separate line at the same indentation level as `if`.
