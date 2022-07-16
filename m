From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: substituteInPlace: accept multiple filenames
Date: Sat, 16 Jul 2022 14:56:31 +0000
Message-ID: <179603.rc922688691@nixpkgs.nixlore.dev>
In-Reply-To: <179603.rc911992646@nixpkgs.nixlore.dev>
References: <179603@nixpkgs.nixlore.dev> <179603.rc911992646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179603#discussion_r922688691
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -771,9 +771,18 @@ substitute() {
> [...]
> +        fi
> +        fileNames+=("$arg")
> +        shift
> +    done
> +
> +    for file in "${fileNames[@]}"; do
> +        substitute "$file" "$file" "$@"
> +    done

I think you can even just write `for arg; do`, and the `in "$@"` is the default.
