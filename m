From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: substituteInPlace: accept multiple filenames
Date: Sat, 16 Jul 2022 15:55:25 +0000
Message-ID: <179603.rc922694317@nixpkgs.nixlore.dev>
In-Reply-To: <179603.rc911992646@nixpkgs.nixlore.dev>
References: <179603@nixpkgs.nixlore.dev> <179603.rc911992646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179603#discussion_r922694317
X-GitHub-Login: Artturin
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

`$file` isn't set and even if it was then `$@` would still contain rest of the filenames
