From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bcachefs tests
Date: Thu, 05 May 2022 00:27:46 +0000
Message-ID: <156071.rc865485806@nixpkgs.nixlore.dev>
In-Reply-To: <156071.rc864774976@nixpkgs.nixlore.dev>
References: <156071@nixpkgs.nixlore.dev> <156071.rc864774976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156071#discussion_r865485806
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -688,6 +688,79 @@ in {
> [...]
> +        "mkfs.ext3 -L boot /dev/vda1",
> +        "mkdir -p /mnt/boot",
> +        "mount /dev/vda1 /mnt/boot",
> +      )
> +    '';
> +  };
> +
> +#  bcachefsEncrypted = makeInstallerTest "bcachefs-encrypted" {

Turns out that won't be needed, I was tripped up by the lack of a prompt typically seen, and thought the entire thing wasn't working.
Just needed to, you know, actually unlock at boot.
