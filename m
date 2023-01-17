From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Tue, 17 Jan 2023 18:20:00 +0000
Message-ID: <209099.rc1072619583@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1069148454@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1069148454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1072619583
X-GitHub-Login: infinisil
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

Good idea, doing that
