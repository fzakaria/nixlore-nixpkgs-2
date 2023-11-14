From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Tue, 14 Nov 2023 13:40:44 +0000
Message-ID: <260241.rc1392599031@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1391825774@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1391825774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1392599031
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -94,6 +98,17 @@ in {
> [...]
> +      description = lib.mdDoc ''
> +        Where the XBOOTLOADER partition is mounted.
> +
> +        If set, this partition will be used as $BOOT to store boot loader entries and extra files
> +        instead of the ESP.
> +      '';
> +    };
> +

I happen to use `systemd-gpt-auto-generator` as a matter of fact, so checking `fileSystems` won't work.

It's true that there is no reverting back if the systemd-boot config is messed up. I can setup an elaborate test in the python script to see if  `xbootldrMountPoint`/`efiSysMountPoint` are mountpoints and if the partition UUID is as expected, but that will need time.

Is such a test a blocker for the PR?
