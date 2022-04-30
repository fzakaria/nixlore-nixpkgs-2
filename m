From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Add initrd secrets support
Date: Sat, 30 Apr 2022 09:33:46 +0000
Message-ID: <170098.rc862335651@nixpkgs.nixlore.dev>
In-Reply-To: <170098.rc857751270@nixpkgs.nixlore.dev>
References: <170098@nixpkgs.nixlore.dev> <170098.rc857751270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170098#discussion_r862335651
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

That seems like a problem that should be addressed, but it seems reasonable enough to consider it out of scope for this PR :+1:
