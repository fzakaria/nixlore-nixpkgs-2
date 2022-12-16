From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 16 Dec 2022 07:40:58 +0000
Message-ID: <205190.rc1050452078@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1049518860@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1049518860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1050452078
X-GitHub-Login: fricklerhandwerk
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

What's better hinges on what the purpose of that script is. If it's supposed to be evaluated on its own, we should state that and make sure it's clear to readers why there is so much impure boilerplate distracting from what the Nix function *actually* does.

From just reading the code I figured that it could as well be a pure function that does what it's told, and the input is built up in the relevant context, namely the test setup.

I agree the invocation is brittle due to its slight cleverness of mixing shell expansion and Nix string interpolation, but that appears like a reasonable price to pay for clearer separation of concerns - as said, given that's the purpose.
