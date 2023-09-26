From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Tue, 26 Sep 2023 08:06:57 +0000
Message-ID: <257229.rc1336801534@nixpkgs.nixlore.dev>
In-Reply-To: <257229.rc1336471445@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.rc1336471445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1336801534
X-GitHub-Login: imincik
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

I think it makes as sense to keep this change in this PR. It is very related to the scope of this PR and I also tried to search for occurence of the original messages and found them only in docs like [this](https://github.com/NixOS/nixpkgs/blob/11f4e814f624face2e8c775a8bd892be6b8b811f/pkgs/development/compilers/llvm/README.md?plain=1#L19) or [this](https://github.com/NixOS/nixpkgs/blob/11f4e814f624face2e8c775a8bd892be6b8b811f/pkgs/development/compilers/llvm/README.md?plain=1#L27)
