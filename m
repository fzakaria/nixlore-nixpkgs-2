From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx & yuzu-{mainline,early-access}: bump
Date: Mon, 05 Apr 2021 05:02:09 +0000
Message-ID: <117995.rc606919629@nixpkgs.nixlore.dev>
In-Reply-To: <117995.rc603910866@nixpkgs.nixlore.dev>
References: <117995@nixpkgs.nixlore.dev> <117995.rc603910866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117995#discussion_r606919629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ryujinx/updater.sh b/pkgs/misc/emulators/ryujinx/updater.sh
> @@ -1,10 +1,32 @@
> [...]
>  set -eo pipefail
>  cd "$(dirname "${BASH_SOURCE[0]}")"
>  
>  deps_file="$(realpath "./deps.nix")"
>  
> +nix-prefetch-git https://github.com/ryujinx/ryujinx --quiet > repo_info
> +new_hash="$(cat repo_info | jq -r ".sha256")"
> +new_rev="$(cat repo_info | jq -r ".rev")"

I meant a bash variable but does not matter that much.
