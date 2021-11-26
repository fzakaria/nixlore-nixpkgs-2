From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] De-lint lib/tests scripts
Date: Fri, 26 Nov 2021 02:32:20 +0000
Message-ID: <147412.rc757194134@nixpkgs.nixlore.dev>
In-Reply-To: <147412.rc757190550@nixpkgs.nixlore.dev>
References: <147412@nixpkgs.nixlore.dev> <147412.rc757190550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147412#discussion_r757194134
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
> @@ -9,17 +10,18 @@ die() {
>  }
>  
>  if test -n "${TEST_LIB:-}"; then
> -  export NIX_PATH=nixpkgs="$(dirname "$TEST_LIB")"
> +  NIX_PATH=nixpkgs="$(dirname "$TEST_LIB")"
>  else
> -  export NIX_PATH=nixpkgs="$(cd $(dirname ${BASH_SOURCE[0]})/../..; pwd)"
> +  NIX_PATH=nixpkgs="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.."; pwd)"

I don't understand. `shellcheck lib/tests/sources.sh` doesn't show that warning, and `set -o errexit` + `shopt -s inherit_errexit` ensures that `|| exit` is unnecessary.
