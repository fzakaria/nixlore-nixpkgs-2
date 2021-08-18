From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] move-docs.sh: shellcheck 2166
Date: Wed, 18 Aug 2021 23:23:00 +0000
Message-ID: <130595.rc691668562@nixpkgs.nixlore.dev>
In-Reply-To: <130595.rc691421494@nixpkgs.nixlore.dev>
References: <130595@nixpkgs.nixlore.dev> <130595.rc691421494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130595#discussion_r691668562
X-GitHub-Login: happysalada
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

You're right here. This was part of something else. Happy to revert.
