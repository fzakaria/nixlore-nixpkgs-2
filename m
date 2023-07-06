From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Thu, 06 Jul 2023 01:52:44 +0000
Message-ID: <241562.rc1253827165@nixpkgs.nixlore.dev>
In-Reply-To: <241562.rc1252510098@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.rc1252510098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1253827165
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -102,14 +129,14 @@ in
> [...]
> +          database = mapAttrs (name: mkDefault) {
> +            user = "lemmy";
> +            host = "/run/postgresql";
> +            port = 5432;
> +            database = "lemmy";
> +            pool_size = 5;
> +          };
> +        }) // lib.foldlAttrs (acc: option: data: acc // lib.setAttrByPath data.setting { _secret = option; }) {} secrets;

I don't think that this is a good idea since we depend on the secret paths not being escaped, I added a comment to prevent confusion.
