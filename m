From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx & yuzu-{mainline,early-access}: bump
Date: Fri, 02 Apr 2021 20:14:06 +0000
Message-ID: <117995.rc606402640@nixpkgs.nixlore.dev>
In-Reply-To: <117995.rc603910866@nixpkgs.nixlore.dev>
References: <117995@nixpkgs.nixlore.dev> <117995.rc603910866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117995#discussion_r606402640
X-GitHub-Login: IvarWithoutBones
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

Do you mean the `nix-prefetch-git` command? If I do that, we need to run it several times which takes quite a while, as it refetches the entire repository. This is why i saved the output to a file, as we can simply re-use it since it outputs both the upstream sha256sum and revision.
