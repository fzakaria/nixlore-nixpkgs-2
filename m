From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Mon, 21 Dec 2020 12:31:23 +0000
Message-ID: <106599.rc546680255@nixpkgs.nixlore.dev>
In-Reply-To: <106599.rc546440358@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.rc546440358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r546680255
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

Yes. Well I could have put each fetcher used in the arguments, but then I would have had to put each fetcher in the arguments of `wrapper.nix` and also inherit each fetcher in the call when I `import ./pkgs/srcs.nix` (in `wrapper.nix`). I too don't like it that much and there's also only 1 fetcher used currently. My intention was that a new definition of a gnuradio package with a source from somewhere else then GitHub will not require changing the arguments passed between the different files.

Perhaps it would be better indeed to put the sources inside the expressions themselves, where each fetcher is available because the expressions are evaluated with `callPackage`. What I wanted to avoid was having duplicate code in each gnuradio package that will define a package has only a certain source for 3.7/3.8. I will think about doing it as best as possible.
