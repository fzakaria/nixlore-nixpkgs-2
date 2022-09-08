From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Thu, 08 Sep 2022 13:44:53 +0000
Message-ID: <172347.rc965990592@nixpkgs.nixlore.dev>
In-Reply-To: <172347@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r965990592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/check-pc-files.sh b/pkgs/development/tools/build-managers/cmake/check-pc-files.sh
> @@ -0,0 +1,13 @@
> +cmakePcfileCheckPhase() {
> +    while IFS= read -rd $'\0' file; do
> +        grepout=$(grep --line-number '}//nix/store' "$file" || true)
> +        if [ -n "$grepout" ]; then
> +            echo "Broken .pc file found! $file" 1>&2
> +            echo "line $grepout" 1>&2

```suggestion
            echo "the following line cannot be valid: $grepout" 1>&2
```
