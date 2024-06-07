From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Fri, 07 Jun 2024 10:51:06 +0000
Message-ID: <245511.rc1631025409@nixpkgs.nixlore.dev>
In-Reply-To: <245511.rc1275600995@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.rc1275600995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r1631025409
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fwenv.nix b/nixos/modules/hardware/fwenv.nix
> @@ -0,0 +1,65 @@
> [...]
> +      default = null;
> +      description = lib.mdDoc "Flash sector size.";
> +    };
> +    numsec = lib.mkOption {
> +      type = with lib.types; nullOr ints.positive;
> +      default = null;
> +      description = lib.mdDoc "Number of sectors";
> +    };

Let's use `strMatching` here. It would be better to have it as a hexadecimal integer, but since that is not supported in Nix the string is really our next best choice.
