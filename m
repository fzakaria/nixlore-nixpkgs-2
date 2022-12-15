From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 15:30:46 +0000
Message-ID: <205190.rc1049784710@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1049518860@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1049518860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049784710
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

I don't think this is a good idea because it requires being aware of Nix escaping. I really should've used `--argstr stringsDir` before, because `--argstr` is the only way to pass data safely to Nix in a script. In addition, it allows more easily evaluating the Nix file on its own with `nix-instantiate --eval normalise.nix --argstr stringsDir ...`
