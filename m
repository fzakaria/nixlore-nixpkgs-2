From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ZFS: Ask for stage 2 encryption passwords using systemd-ask-password
Date: Thu, 02 Jul 2020 17:23:32 +0000
Message-ID: <91344.rc449165456@nixpkgs.nixlore.dev>
In-Reply-To: <91344.rc449155412@nixpkgs.nixlore.dev>
References: <91344@nixpkgs.nixlore.dev> <91344.rc449155412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91344#discussion_r449165456
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -146,6 +148,7 @@ in
>      # We use `mkAfter` to ensure that LUKS password prompt would be shown earlier than the splash screen.
>      boot.initrd.preLVMCommands = mkAfter ''
>        mkdir -p /etc/plymouth
> +      mkdir /run/plymouth

There's definitely no harm in `-p` but it's definitely not necessary. `/run` is created extremely early in stage 1.
