From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Do not merge] autoconfCache: new hook
Date: Wed, 11 May 2022 03:00:50 +0000
Message-ID: <172395.rc869828721@nixpkgs.nixlore.dev>
In-Reply-To: <172395.rc869723600@nixpkgs.nixlore.dev>
References: <172395@nixpkgs.nixlore.dev> <172395.rc869723600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395#discussion_r869828721
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/autoconf-cache/default.nix b/pkgs/build-support/autoconf-cache/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = ./src;
> +
> +  buildInputs = [ gettext autoconf automake ];
> +  buildPhase = ''
> +    autoreconf --install --force
> +    echo 'declare -p > seed.1' >> configure
> +    ./configure
> +    grep -E -- '-- (ac|am|gl)_cv_' < seed.1 | sed 's/declare --/export/' > seed.2

This is good, very good. Now `hello` is down from 17 seconds to 6 seconds for whole build; `./configure` is faster by factor 10.

I didn't find way to fit it into `stdenv`, though. I think merging `autoconfCache` hook with `autoreconfHook` though. Thoughts?
