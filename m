From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Thu, 28 Sep 2023 01:29:00 +0000
Message-ID: <256407.rc1339406853@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1337899537@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1337899537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1339406853
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -27,10 +55,43 @@ in {
> [...]
> +      '';
> +    };
>      settings = mkOption {
> -      type = types.submodule {
> +      type = types.attrsOf (types.submodule {
>          freeformType = format.type;
> -      };
> +      });

Fair! Btw `freeformType` isn't needed unless there's actual options declared. So in this case `type = types.attrsOf format.type` would be enough. Probably also more efficient.
