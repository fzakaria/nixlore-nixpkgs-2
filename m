From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Add initrd secrets support
Date: Mon, 25 Apr 2022 15:22:13 +0000
Message-ID: <170098.rc857751270@nixpkgs.nixlore.dev>
In-Reply-To: <170098.patch.fa2c9b41d4fc@nixpkgs.nixlore.dev>
References: <170098@nixpkgs.nixlore.dev> <170098.patch.fa2c9b41d4fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170098#discussion_r857751270
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-luks-keyfile.nix b/nixos/tests/systemd-initrd-luks-keyfile.nix
> @@ -32,7 +32,7 @@ in {
>          };
>        };
>        virtualisation.bootDevice = "/dev/mapper/cryptroot";
> -      boot.initrd.systemd.contents."/etc/cryptroot.key".source = keyfile;
> +      boot.initrd.secrets."/etc/cryptroot.key" = keyfile;

It would be good to test this with the file not being loaded from the nix store, as one would want it in "real" use.
