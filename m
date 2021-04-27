From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipewire: 0.3.25 -> 0.3.26
Date: Tue, 27 Apr 2021 14:46:09 +0000
Message-ID: <120833.rc621281311@nixpkgs.nixlore.dev>
In-Reply-To: <120833.patch.fb86d324d1a6@nixpkgs.nixlore.dev>
References: <120833@nixpkgs.nixlore.dev> <120833.patch.fb86d324d1a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120833#discussion_r621281311
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/update.sh b/pkgs/development/libraries/pipewire/update.sh
> @@ -0,0 +1,24 @@
> [...]
> +# shellcheck shell=bash
> +
> +set -o errexit -o pipefail -o nounset -o errtrace
> +shopt -s inherit_errexit
> +shopt -s nullglob
> +IFS=$'\n'
> +
> +NIXPKGS_ROOT="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/../../../.."

Just a suggestion
```suggestion
NIXPKGS_ROOT="$(git rev-parse --show-toplevel)"
```
This assumes that this is run in a Git checkout of nixpkgs but that is most likely the case.
