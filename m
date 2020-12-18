From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Fri, 18 Dec 2020 19:05:39 +0000
Message-ID: <106767.rc546033323@nixpkgs.nixlore.dev>
In-Reply-To: <106767.patch.9a283a038d3c@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev> <106767.patch.9a283a038d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#discussion_r546033323
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -672,14 +672,31 @@ in
> [...]
> -            [
> -              (mkIf options.config.isDefined {
> -                path = config.config.system.build.toplevel;
> -              })
> -            ];
> +          config = let
> +            # Throw an error when removed option `pkgs` is used.
> +            # Because this is a submodule we cannot use `mkRemovedOptionModule` or option `assertions`.

Just hours ago Infinisil merged PR #97023 that should remove this limitation.
It had to be reverted because an issue came up but I'd keep it in mind.
