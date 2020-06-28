From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 3.4.1 -> 3.7.10
Date: Sun, 28 Jun 2020 11:10:26 +0000
Message-ID: <91589.c650735590@nixpkgs.nixlore.dev>
In-Reply-To: <91589@nixpkgs.nixlore.dev>
References: <91589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91589#issuecomment-650735590
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, I’ll update the PR.

--
For a successful technology, reality must take precedence over public relations, for nature cannot be fooled. (R. P. Feynman)

> Am 27.06.2020 um 20:56 schrieb Daniël de Kok <notifications@github.com>:
>
> ﻿
> @danieldk requested changes on this pull request.
>
> Thank you for contributing to nixpkgs! I have added one requested change.
>
> In pkgs/development/tools/misc/ccache/default.nix:
>
> >    src = fetchurl {
> -    sha256 = "1pppi4jbkkj641cdynmc35jaj40jjicw7gj75ran5qs5886jcblc";
> -    url = "mirror://samba/ccache/${pname}-${version}.tar.xz";
> +    sha256 = "0a7dajdpnh14nmd10ji897rzqn6847lr36hdbig2rv7sxbc6d58c";
> +    url = "https://github.com/ccache/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
>    };
> Since the source is on GitHub now, we can use fetchFromGitHub:
>
>   src = fetchFromGitHub {
>     owner = pname;
>     repo = pname;
>     rev = "v${version}";
>     sha256 = "0v6pvj50y18fxh2f6cx6xyg545xcpxfmrcg9bzbc6lc5acrvvjm7";
>   };
> fetchFromGitHub should also be added as an argument to the derivation at the top. fetchurl can be removed, since it is then not used anymore.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or unsubscribe.
