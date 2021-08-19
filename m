From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] move-docs.sh: shellcheck 2166
Date: Thu, 19 Aug 2021 11:36:58 +0000
Message-ID: <130595.rc692029801@nixpkgs.nixlore.dev>
In-Reply-To: <130595.rc691421494@nixpkgs.nixlore.dev>
References: <130595@nixpkgs.nixlore.dev> <130595.rc691421494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130595#discussion_r692029801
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

Yes, I would like to bring in the logic simplification part, I don't mind renaming the commit if you want.
I don't mind removing the `[[` -> `[`.
Let me know what you think should be removed and I can have a look.
