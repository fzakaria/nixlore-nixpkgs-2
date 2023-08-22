From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 5.9.0 -> 5.9.2
Date: Tue, 22 Aug 2023 14:45:53 +0000
Message-ID: <250624.rc1301764147@nixpkgs.nixlore.dev>
In-Reply-To: <250624.rc1301169792@nixpkgs.nixlore.dev>
References: <250624@nixpkgs.nixlore.dev> <250624.rc1301169792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250624#discussion_r1301764147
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

I don't understand. The docs added in #221716 say:

> If the application has cargo `git` dependencies, the `cargoHash`/`cargoSha256`
approach will not work

Is this relevant for our case? I don't understand what would be the motivation to manually copy `Cargo.lock` from the upstream source if that is not the case - seems like a lot of headache for no reason.
