From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Mon, 12 Sep 2022 14:07:06 +0000
Message-ID: <188949.rc968467041@nixpkgs.nixlore.dev>
In-Reply-To: <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r968467041
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,227 @@
> [...]
> +        };
> +      };
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.listmonk;
> +        defaultText = lib.literalExpression "pkgs.listmonk";
> +        description = lib.mdDoc "Package to use for this service";
> +      };

maybe?
```suggestion
      package = mkPackageOption pkgs "listmonk" {};
```
