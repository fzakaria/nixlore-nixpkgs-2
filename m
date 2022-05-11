From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Do not merge] autoconfCache: new hook
Date: Wed, 11 May 2022 03:14:20 +0000
Message-ID: <172395.rc869833314@nixpkgs.nixlore.dev>
In-Reply-To: <172395.rc869723600@nixpkgs.nixlore.dev>
References: <172395@nixpkgs.nixlore.dev> <172395.rc869723600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395#discussion_r869833314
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

If I try to add `extraBuildInputs = [ prevStage.autoconfCache ]` into stdenv/linux, I get following error:

```
; nix-build -A stdenv
error: anonymous function at /home/kaction/devel/nix/nixpkgs/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'postFetch'

at /home/kaction/devel/nix/nixpkgs/pkgs/build-support/fetchpatch/default.nix:31:1:

30| in
31| lib.throwIfNot (excludes == [] || includes == [])
| ^
32|   "fetchpatch: cannot use excludes and includes simultaneously"
(use '--show-trace' to show detailed location information)
```

It think it is about pulling python (dependency of gnulib-tool) into bootstrap process.
