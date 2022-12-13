From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 21:28:50 +0000
Message-ID: <205190.rc1047771098@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1047771098
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/path.sh b/lib/tests/path.sh
> @@ -0,0 +1,186 @@
> [...]
> +        if [[ "$doubleResult" != "$result" ]]; then
> +            die "For valid subpath \"$str\", normalising it once gives \"$result\" but normalising it twice gives a different result: \"$doubleResult\""
> +        fi
> +
> +        # Check the law that it doesn't change the result of a realpath
> +        mkdir -p -- "$str" "$result"
> +        real_orig=$(realpath -- "$str")
> +        real_norm=$(realpath -- "$result")

A small concern I have is that I don't think `realpath` exists on Darwin. We should really have a `shell.nix` file for `lib/tests`, but that doesn't exist atm
