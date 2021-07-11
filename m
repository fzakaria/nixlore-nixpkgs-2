From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: fix faulty array inclusion condition
Date: Sun, 11 Jul 2021 02:52:22 +0000
Message-ID: <129903.rc667412318@nixpkgs.nixlore.dev>
In-Reply-To: <129903.rc667409476@nixpkgs.nixlore.dev>
References: <129903@nixpkgs.nixlore.dev> <129903.rc667409476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129903#discussion_r667412318
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -372,9 +372,11 @@ findInputs() {
>      # so checking the array with "${!var}[@]" does not work
>      # check if $pkgs is in the var ref array
>      # TODO(@Ericson2314): Restore using associative array
> -    if [[ "${var}[*]" = *" $pkg "* ]]; then
> -        return 0
> -    fi
> +    for el in "${!var:-}[@]"; do

> Oh wow, I just realised, I was testing in another shell, this doesn't work in bash. My apologies!
I was testing with osh, that I assumed to be equivalent, but in this case it is not.

No problem, at least we're now on the same page, that's at least a start.

Btw.: Thanks for doing the OSH stdenv work :-)
