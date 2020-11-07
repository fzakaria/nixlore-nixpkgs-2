From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-test-python: disallow aliases
Date: Sat, 07 Nov 2020 19:32:57 +0000
Message-ID: <103074.rc519210346@nixpkgs.nixlore.dev>
In-Reply-To: <103074.rc519192511@nixpkgs.nixlore.dev>
References: <103074@nixpkgs.nixlore.dev> <103074.rc519192511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103074#discussion_r519210346
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -103,7 +103,12 @@ rec {
>                {
>                  virtualisation.qemu.package = qemu_pkg;
>                }
> -            );
> +            ) ++ [(
> +              {
> +                # Ensure we do not use aliases.

Do we have to use the `nixpkgs.config` options? Do these even work with flakes? Can't this be set (somehow conditionally) on importing the nixpkgs that are used here?
