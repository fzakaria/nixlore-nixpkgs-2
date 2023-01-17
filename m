From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix issue 16182 `Error: _assignFirst found no valid variant!`
Date: Tue, 17 Jan 2023 10:07:35 +0000
Message-ID: <211082.rc1072011526@nixpkgs.nixlore.dev>
In-Reply-To: <211082.rc1071558771@nixpkgs.nixlore.dev>
References: <211082@nixpkgs.nixlore.dev> <211082.rc1071558771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211082#discussion_r1072011526
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -4,16 +4,30 @@ preFixupHooks+=(_multioutDocs)
> [...]
>      done
> -    echo "Error: _assignFirst found no valid variant!"
> +    echo
> +    echo "error: _assignFirst: could not find a non-empty variable to assign to ${varName}. The following variables were all unset or empty: $*."
> +    if [ -z "${out:-}" ]; then
> +        echo '       If you do not want an "out" output in your derivation, make sure to define'
> +        echo '       the other specific required outputs. This can be achieved by picking one'
> +        echo "       of $* to add as an output."

Of course. Not suggesting to do anything fancy. How about this? Just setting them off will make it easily readable without much fuzz.
```suggestion
        echo "       of the following to add as an output:"
        echo "           $*"
```
