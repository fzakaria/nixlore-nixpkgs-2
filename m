From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 5.9.0 -> 5.9.2
Date: Tue, 22 Aug 2023 15:06:01 +0000
Message-ID: <250624.rc1301794801@nixpkgs.nixlore.dev>
In-Reply-To: <250624.rc1301169792@nixpkgs.nixlore.dev>
References: <250624@nixpkgs.nixlore.dev> <250624.rc1301169792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250624#discussion_r1301794801
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texlab/default.nix b/pkgs/development/tools/misc/texlab/default.nix
> @@ -15,16 +15,18 @@ let
> [...]
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-mF0vbKdTACGeL1NZ57kzZANxjcHX92WtRJoU2Z4iJiM=";
> +    hash = "sha256-ZWvxi000wxjCzAe8PnzLb3z7smBc95gky0WyrkzVmEc=";
>    };
>  
> -  cargoHash = "sha256-io0dkKDNoF+1n7D1q1JShd/Gj5Ce1Uh3dnM6uiTw0Vs=";
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

https://github.com/NixOS/nixpkgs/pull/221716 was just an approach to solve the core problems in https://github.com/NixOS/nixpkgs/pull/217084 with minimal impact, but https://github.com/NixOS/nixpkgs/pull/217084 also made some pretty good points for why `importCargoLock` should be used in general.

It's not a hard requirement in our case, but the way `importCargoLock` splits the dependencies into multiple derivations allows them to be more efficiently cached with other rust packages.

For me I feel like that's worth the maintenance (especially since all other rust packages I maintain have a hard requirement for it) - but I can switch back to the hash approach if you'd prefer it instead.
