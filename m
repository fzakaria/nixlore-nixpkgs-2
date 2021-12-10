From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Fri, 10 Dec 2021 14:00:03 +0000
Message-ID: <144811.c990996649@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-990996649
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This serves as a workaround:
> 
> ```diff
> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> index 198a6eae600..076dd199fd1 100755
> --- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> +++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -360,14 +360,16 @@ if [ "$action" = edit ]; then
>      exit 1
>  fi
> 
> -
> +ORIGIN_PWD="$PWD"
>  tmpDir=$(mktemp -t -d nixos-rebuild.XXXXXX)
>  SSHOPTS="$NIX_SSHOPTS -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o ControlPersist=60"
> +cd "$tmpDir"
> 
>  cleanup() {
>      for ctrl in "$tmpDir"/ssh-*; do
>          ssh -o ControlPath="$ctrl" -O exit dummyhost 2>/dev/null || true
>      done
> +    cd "$ORIGIN_PWD"
>      rm -rf "$tmpDir"
>  }
>  trap cleanup EXIT
> ```
> 
> What this patch does is switch to the temporary directory until the command finishes. This avoids this issue where `--out-link` becomes a symbolic link for something that is inside the directory you're running a command if inside `/nix/store/something-*`.
> 
> Not sure if this would be a good approach, but it maybe a temporary fix until we find a better solution, specially considering that it can break some systems like mine (the issue happens when trying to update the `systemd-bootd` bootloader, Grub seems fine).

I opened a PR with this "fix": https://github.com/NixOS/nixpkgs/pull/150065
