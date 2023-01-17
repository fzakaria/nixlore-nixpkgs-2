From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix issue 16182 `Error: _assignFirst found no valid variant!`
Date: Tue, 17 Jan 2023 13:55:42 +0000
Message-ID: <211082.rc1072238756@nixpkgs.nixlore.dev>
In-Reply-To: <211082.rc1071558771@nixpkgs.nixlore.dev>
References: <211082@nixpkgs.nixlore.dev> <211082.rc1071558771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211082#discussion_r1072238756
X-GitHub-Login: roberth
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

I've committed the first suggestion. Repeating the variables on a separate line here seems to add too much weight, as they're a repetition of the variables above. I figured repeating them would be more readable than referencing them. It will like like `of bin dev to add as an output`. I don't think that's too bad when they were previously accentuated by having their own indented line.
