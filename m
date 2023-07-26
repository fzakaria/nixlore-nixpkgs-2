From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 26 Jul 2023 19:39:15 +0000
Message-ID: <177272.rc1275409381@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1275409381
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -117,28 +124,105 @@ let
> [...]
> +                handler = mkOption {
> +                  type = handlerType;
> +                  description = "Specify the handler for matched problems";
> +                };
> +
> +                # Temporary hack to get assertions in submodules, see global assertions below
> +                assertions = mkOption {
> +                  type = types.listOf types.unspecified;

Same here, `types.unspecified` is not good
