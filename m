From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 19:31:45 +0000
Message-ID: <213871.rc1110262006@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110104104@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110104104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110262006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
> @@ -0,0 +1,150 @@
> [...]
> +  pkgs ? import nixpkgsSource {
> +    config.allowUnfree = true;
> +  },
> +  */
> +
> +  # If you want to use the in-tree version of nixpkgs:
> +  pkgs ? import ../../../../.. {
> +    config.allowUnfree = true;

The problem is that it cannot be sourced by any other nix file because it would enable unfree packages which we don't want to on hydra.
