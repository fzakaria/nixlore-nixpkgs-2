From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synergy: add encryption support to server
Date: Tue, 01 Jun 2021 13:07:33 +0000
Message-ID: <125002.rc643085614@nixpkgs.nixlore.dev>
In-Reply-To: <125002.patch.706ce9e2308a@nixpkgs.nixlore.dev>
References: <125002@nixpkgs.nixlore.dev> <125002.patch.706ce9e2308a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125002#discussion_r643085614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
> @@ -70,6 +70,26 @@ in
> [...]
> +              a valid product key.
> +            '';
> +          };
> +
> +          cert = mkOption {
> +            type = types.nullOr types.path;
> +            default = null;
> +            example = ~/.synergy/SSL/Synergy.pem;

~ is relative to the user run. I think an absolute path would be better.
