From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: substituteInPlace: accept multiple filenames
Date: Fri, 01 Jul 2022 14:02:47 +0000
Message-ID: <179603.rc911992646@nixpkgs.nixlore.dev>
In-Reply-To: <179603.patch.ba1efa71ae3d@nixpkgs.nixlore.dev>
References: <179603@nixpkgs.nixlore.dev> <179603.patch.ba1efa71ae3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179603#discussion_r911992646
X-GitHub-Login: SuperSandro2000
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

```suggestion
    for arg in "$@"; do
        if [[ "$arg" = "--"* ]]; then
            break
        fi
        substitute "$file" "$file" "$@"
        shift
    done
```
maybe, I am not sure
