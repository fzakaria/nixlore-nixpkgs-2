From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 16 Dec 2022 17:08:41 +0000
Message-ID: <205190.rc1050974589@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1049518860@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1049518860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1050974589
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.sh b/lib/path/tests/prop.sh
> @@ -0,0 +1,186 @@
> [...]
> +    echo >&2 "Trying to normalise the generated path-like strings with Nix"
> +fi
> +
> +# Precalculate all normalisations with a single Nix call. Calling Nix for each
> +# string individually would take way too long
> +nix-instantiate --eval --strict --json \
> +    --arg libpath "$TEST_LIB" \
> +    --arg stringsDir "$tmp/strings" \

While pair programming together, we reached consensus to at least read in all the strings at the top of the `normalise.nix` file
