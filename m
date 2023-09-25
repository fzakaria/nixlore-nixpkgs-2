From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 13:44:23 +0000
Message-ID: <257229.rc1335912477@nixpkgs.nixlore.dev>
In-Reply-To: <257229.rc1335681845@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.rc1335681845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1335912477
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1508,17 +1508,7 @@ distPhase() {
> [...]
> -        buildPhase) echo "building";;
> -        checkPhase) echo "running tests";;
> -        installPhase) echo "installing";;
> -        fixupPhase) echo "post-installation fixup";;
> -        installCheckPhase) echo "running install tests";;
> -        *) echo "$phase";;
> -    esac
> +        echo "started $phase"

@lorenzleutgeb , thank you very much for review. I agree adding `phase` word to the message is a good idea.
