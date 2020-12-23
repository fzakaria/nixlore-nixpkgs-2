From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Wed, 23 Dec 2020 15:14:19 +0000
Message-ID: <106599.rc548006294@nixpkgs.nixlore.dev>
In-Reply-To: <106599.rc546440358@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.rc546440358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r548006294
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/pkgs/srcs.nix b/pkgs/applications/radio/gnuradio/pkgs/srcs.nix
> @@ -0,0 +1,113 @@
> +{ lib
> +, ver
> +# Needed for fetching sources
> +, pkgs

I agree that it's more compact and more readable. I pushed 6c20dd4f91ca76864caa647d19dcb13ba63a5293 now (which will be squashed eventually) that removes `srcs.nix` and there is not much duplicate code going on. `mkDerivation.nix` is where the shared logic of "Don't build this derivation for an incompatible gnuradio" is going on.
