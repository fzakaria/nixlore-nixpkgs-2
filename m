From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: fix faulty array inclusion condition
Date: Sun, 11 Jul 2021 03:04:32 +0000
Message-ID: <129903.rc667413307@nixpkgs.nixlore.dev>
In-Reply-To: <129903.rc667409476@nixpkgs.nixlore.dev>
References: <129903@nixpkgs.nixlore.dev> <129903.rc667409476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129903#discussion_r667413307
X-GitHub-Login: happysalada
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

I tested something new with bash, could you take a look when you have a moment?
it's using bash reference with `-n` introduced in bash 4.3
Since what we actually have is a reference, i thought we might as well make it explicit.
I tried to take into account the fact that the array might be undefined by going through an empty array.
Curious to have your thoughts.
