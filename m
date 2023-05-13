From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde/gear: 23.04.0 -> 23.04.1
Date: Sat, 13 May 2023 11:20:32 +0000
Message-ID: <231421.rc1192967294@nixpkgs.nixlore.dev>
In-Reply-To: <231421.rc1192150884@nixpkgs.nixlore.dev>
References: <231421@nixpkgs.nixlore.dev> <231421.rc1192150884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231421#discussion_r1192967294
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/angelfish.nix b/pkgs/applications/kde/angelfish.nix
> @@ -20,26 +20,19 @@
> [...]
> -if cargoShaForVersion != srcs.angelfish.version
> -then builtins.throw ''
> -  angelfish package update is incomplete.
> -         Hash for cargo dependencies is declared for version ${cargoShaForVersion}, but we're building ${srcs.angelfish.version}.
> -         Update the cargoSha256 and cargoShaForVersion for angelfish.
> -'' else
> +, cargoShaForVersion ? "23.04.1"
> +, cargoSha256 ? "sha256-whMfpElpFB7D+dHHJrbwINFL4bVpHTlcZX+mdBfiqEE="

It was left there to be easier to override, I don't have a strong opinion either way
