From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 5.9.0 -> 5.9.2
Date: Tue, 22 Aug 2023 16:11:40 +0000
Message-ID: <250624.rc1301880335@nixpkgs.nixlore.dev>
In-Reply-To: <250624.rc1301169792@nixpkgs.nixlore.dev>
References: <250624@nixpkgs.nixlore.dev> <250624.rc1301169792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250624#discussion_r1301880335
X-GitHub-Login: doronbehar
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

I am sorry, some of the terms in https://github.com/NixOS/nixpkgs/pull/217084 were not clear to me but I do understand the general motivation to vendor `Cargo.lock`. However, the main advantage of Nix compared to other distributions, of automatic updates, using `nixpkgs-update` or `nix-udpate` don't yet support updating these `Cargo.lock` files automatically for as far as I know. Hence I honestly tend to not adopt this change as of now, unless we get an alternative 1 command update method.
