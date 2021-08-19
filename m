From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 20:13:39 +0000
Message-ID: <106574.rc692452056@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc692449397@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc692449397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692452056
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
> @@ -18,4 +59,17 @@
>        };
>      };
>    };
> +
> +  config = lib.mkIf config.ec2.zfs.enable {
> +    networking.hostId = lib.mkDefault "00000000";

I believe hostId is just to differentiate between pools that were previously imported on another machine (and not properly exported). Not entirely certain, though.
