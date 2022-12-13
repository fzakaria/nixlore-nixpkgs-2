From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 12:35:19 +0000
Message-ID: <205190.rc1047099703@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1215380601@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1215380601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1047099703
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/path.sh b/lib/tests/path.sh
> @@ -0,0 +1,159 @@
> [...]
> +    if [[ "$debug" -ge 2 ]]; then
> +        echo >&2 "String $str gets normalised to $result and file path $real_orig"
> +    fi
> +    norm_to_real["$result"]="$real_orig"
> +done
> +
> +if [[ "$debug" -ge 1 ]]; then
> +    echo >&2 "$(bc <<< "scale=1; 100 / $count * $invalid")% of the total $count generated strings were invalid subpath strings"

```suggestion
    echo >&2 "$(bc <<< "scale=1; 100 / $count * $invalid")% of the total $count generated strings were invalid subpath strings, and were therefore ignored"
```
