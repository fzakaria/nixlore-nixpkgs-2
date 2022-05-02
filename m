From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: Add loadLatestSave
Date: Mon, 02 May 2022 17:41:09 +0000
Message-ID: <170912.rc863047169@nixpkgs.nixlore.dev>
In-Reply-To: <170912.patch.dcade93a2517@nixpkgs.nixlore.dev>
References: <170912@nixpkgs.nixlore.dev> <170912.patch.dcade93a2517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170912#discussion_r863047169
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -87,6 +87,18 @@ in
>            a new map with default settings will be generated before starting the service.
>          '';
>        };
> +      loadLatestSave = mkOption {
> +        type = types.bool;
> +        default = true;

This is technically a breaking change. Also introducing "impure" behavior feels like this is becoming less declarative, and stateful.

cc @SuperSandro2000
