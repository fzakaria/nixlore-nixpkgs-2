From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sun, 10 Apr 2022 09:30:04 +0000
Message-ID: <168083.rc846747947@nixpkgs.nixlore.dev>
In-Reply-To: <168083.rc846716156@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev> <168083.rc846716156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#discussion_r846747947
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -145,7 +145,19 @@ let
> [...]
> +      cpu = {
> +        # According to PEP600, Python's name for the Power PC
> +        # architecture is "ppc", not "powerpc".  Without the Rosetta
> +        # Stone below, the PEP600 requirement that "${ARCH} matches
> +        # the return value from distutils.util.get_platform()" fails.
> +        # https://peps.python.org/pep-0600/
> +        powerpc = "ppc";
> +        powerpcle = "ppc";

Yes indeed, how embarrassing.  I've pushed the fix.
