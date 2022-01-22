From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bcachefs tests
Date: Sat, 22 Jan 2022 00:18:49 +0000
Message-ID: <156071.rc790071416@nixpkgs.nixlore.dev>
In-Reply-To: <156071.rc790070731@nixpkgs.nixlore.dev>
References: <156071@nixpkgs.nixlore.dev> <156071.rc790070731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156071#discussion_r790071416
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -685,6 +685,65 @@ in {
> [...]
> +    '';
> +
> +    createPartitions = ''
> +      machine.succeed(
> +          "sgdisk -Z /dev/vda",
> +          "sgdisk -n 1:0:+1M -n 2:0:+100M -n 3:0:+200M -N 4 -t 1:ef02 -t 2:8304 -t 3:8304 -t 4:8304 -c 2:root -c 3:root -c 4:root /dev/vda",
> +          "mkfs.bcachefs -L root --metadata_replicas 2 /dev/vda2 /dev/vda3 /dev/vda4",
> +          "mount -t bcachefs /dev/vda2:/dev/vda3:/dev/vda4 /mnt",

bcachefs.org is outdated IIRC, also that seems to be a typo on their part, should be ``--promote_target``.
This is what should be used. https://bcachefs.org/bcachefs-principles-of-operation.pdf
Anyway yeah, I'll add the targets.
