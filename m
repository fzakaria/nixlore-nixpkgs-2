From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 23:20:18 +0000
Message-ID: <257229.rc1336471445@nixpkgs.nixlore.dev>
In-Reply-To: <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1336471445
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1508,31 +1508,20 @@ distPhase() {
> [...]
> -        buildPhase) echo "building";;
> -        checkPhase) echo "running tests";;
> -        installPhase) echo "installing";;
> -        fixupPhase) echo "post-installation fixup";;
> -        installCheckPhase) echo "running install tests";;
> -        *) echo "$phase";;
> -    esac
> +        echo "started phase: $phase"

:+1: on removing the special casing of certain phases, would be fine to split this in to it's own PR and merging as is.

I looked through the github search for a few of the strings and couldn't see anyone using them.
