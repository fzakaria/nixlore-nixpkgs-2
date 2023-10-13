From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: substituteStream: deprecate `--replace` in favor of `--replace-{fail,warn,quiet}`
Date: Fri, 13 Oct 2023 21:29:44 +0000
Message-ID: <260776.rc1358865793@nixpkgs.nixlore.dev>
In-Reply-To: <260776.rc1358697138@nixpkgs.nixlore.dev>
References: <260776@nixpkgs.nixlore.dev> <260776.rc1358697138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260776#discussion_r1358865793
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -834,9 +834,24 @@ substituteStream() {
> [...]
>              --replace)
> +                if [ -z "$has_warned_replace_deprecation" ]; then
> +                    echo "substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (in $description)" >&2
> +                    has_warned_replace_deprecation=1
> +                fi
> +                ;&
> +            --replace-warn)
> +                is_required=

No, its setting it to empty, to trigger the `[ -z x ]` test.
Would you prefer this?
```suggestion
                is_required=""
```
