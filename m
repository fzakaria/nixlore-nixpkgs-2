From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] move-docs.sh: shellcheck 2166
Date: Thu, 19 Aug 2021 12:02:25 +0000
Message-ID: <130595.rc692045880@nixpkgs.nixlore.dev>
In-Reply-To: <130595.rc691421494@nixpkgs.nixlore.dev>
References: <130595@nixpkgs.nixlore.dev> <130595.rc691421494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130595#discussion_r692045880
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1,7 +1,7 @@
>  set -eu
>  set -o pipefail
>  
> -if [ -n "${BASH_VERSINFO-}" ] && [ "${BASH_VERSINFO-}" -lt 4 ]; then
> +if [[ -n "${BASH_VERSINFO-}" && "${BASH_VERSINFO-}" -lt 4 ]]; then

I would expect logic simplification to be in a commit mentioning logic simplification, and `[` to `[[` conversion can happen, but then it should be called something about conditional style. I just don't think like having a commit called SC 2166 doing two different things, of which neither is actually a fix for SC 2166, is a good idea.

(Having a single commit with a long commit message is also fine — I just want to avoid an actively misleading commit title)
