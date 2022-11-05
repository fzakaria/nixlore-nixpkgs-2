From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:37:30 +0000
Message-ID: <189977.rc1014729761@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014335481@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014335481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014729761
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh
> @@ -0,0 +1,291 @@
> [...]
> +    echo "original flags to $prog:" >&2
> +    printf "  %q\n" ${params+"${params[@]}"} >&2
> +    echo "extra flags after to $prog:" >&2
> +    printf "  %q\n" ${extraAfter+"${extraAfter[@]}"} >&2
> +fi
> +
> +PATH="$path_backup"
> +# Old bash workaround, see above.

Hmm, I copied this from cc-wrapper: https://github.com/NixOS/nixpkgs/blob/1e624ddfc67e826862cd56b0b3c6bc4caea5e371/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L220

The idea was to make the two diffable, but I'm not sure how well that holds up.
