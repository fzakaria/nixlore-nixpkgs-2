From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: substituteStream: deprecate `--replace` in favor of `--replace-{fail,warn,quiet}`
Date: Sat, 14 Oct 2023 01:23:46 +0000
Message-ID: <260776.rc1359026283@nixpkgs.nixlore.dev>
In-Reply-To: <260776.rc1358697138@nixpkgs.nixlore.dev>
References: <260776@nixpkgs.nixlore.dev> <260776.rc1358697138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260776#discussion_r1359026283
X-GitHub-Login: AndersonTorres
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

Yes. Shell script is known to be a very sensitive language.
