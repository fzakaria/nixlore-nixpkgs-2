From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoc: set revdate
Date: Wed, 03 Feb 2021 10:33:10 +0000
Message-ID: <111572.rc569302894@nixpkgs.nixlore.dev>
In-Reply-To: <111572.rc569153293@nixpkgs.nixlore.dev>
References: <111572@nixpkgs.nixlore.dev> <111572.rc569153293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111572#discussion_r569302894
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -262,6 +262,7 @@ stdenv.mkDerivation rec {
>      patchShebangs .
>  
>      sed -i -e "s,/etc/vim,,g" Makefile.in
> +    sed -i -e "s,python3 a2x.py,python3 a2x.py -a revdate=01/01/1980,g" Makefile.in

> @danieldk something like this? [tomberek@fac4450](https://github.com/tomberek/nixpkgs/commit/fac4450a9d475a49375f89a8c4b2864f931f0da9)

It's still a bit hard to read without context. Maybe:

```
# Note: this substitution will not work in the planned 10.0.0 release:
#
# https://github.com/asciidoc/asciidoc-py3/commit/dfffda23381014481cd13e8e9d8f131e1f93f08a
#
# Update this substitution to:
#
# --replace "python3 -m asciidoc.a2x" "python3 -m asciidoc.a2x -a revdate=01/01/1980"
```

It would also be good to add something above the

```
src = fetchFromGitHub {
```

line like:

```
# Note: a substitution to improve reproducibility should be updated once 10.0.0 is
# released. See the comment in `patchPhase` for more information.
```

Otherwise, this will most likely be missed in a future update :wink: .

> Note: noticed the `/etc/vim` replacement doesn't do anything.

Ah, indeed. Could you remove it in a separate commit in this PR?
