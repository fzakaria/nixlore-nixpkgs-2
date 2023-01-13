From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Fri, 13 Jan 2023 09:39:16 +0000
Message-ID: <209099.rc1069148454@nixpkgs.nixlore.dev>
In-Reply-To: <209099@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1069148454
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.sh b/lib/path/tests/prop.sh
> @@ -53,29 +55,53 @@ fi
> [...]
> +mkdir -p "$tmp/strings/$listIndex"
>  while IFS= read -r -d $'\0' str; do
> -    echo -n "$str" > "$tmp/strings/${#strings[@]}"
> +    if [[ -z "$str" ]]; then
> +
> +        if [[ "$debug" -ge 2 ]]; then
> +            echo >&2 "Generated list separator"
> +        fi

I think we should just have a `debug` function that takes a string and does the check. The conditional is an implementation detail of how the verbosity value works, and exposing it makes the surrounding business logic harder to read due to the visual noise.
