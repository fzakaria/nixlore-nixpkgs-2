From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 5.9.0 -> 5.9.2
Date: Tue, 22 Aug 2023 14:13:11 +0000
Message-ID: <250624.rc1301715362@nixpkgs.nixlore.dev>
In-Reply-To: <250624.rc1301169792@nixpkgs.nixlore.dev>
References: <250624@nixpkgs.nixlore.dev> <250624.rc1301169792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250624#discussion_r1301715362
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

Oh oops sorry should've explained this more. This is using upstream's Cargo.lock. There's no functional difference, but uses `importCargoLock` to more finely split cargo dependencies into separate derivations: https://github.com/NixOS/nixpkgs/pull/217084

It's not really needed - I mainly just wanted to keep the same approach for all the rust packages I'm a maintainer on (since #221716).
