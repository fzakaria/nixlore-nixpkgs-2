From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx & yuzu-{mainline,early-access}: bump
Date: Tue, 30 Mar 2021 14:27:28 +0000
Message-ID: <117995.rc604148929@nixpkgs.nixlore.dev>
In-Reply-To: <117995.patch.3bf401f2482d@nixpkgs.nixlore.dev>
References: <117995@nixpkgs.nixlore.dev> <117995.patch.3bf401f2482d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117995#discussion_r604148929
X-GitHub-Login: glittershark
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

```suggestion
new_hash="$(jq -r ".sha256" < repo_info)"
new_rev="$(jq -r ".rev" < repo_info)"
```
