From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Construct SSH options using arrays
Date: Sun, 01 Jan 2023 02:14:12 +0000
Message-ID: <148906.rc1059697168@nixpkgs.nixlore.dev>
In-Reply-To: <148906.rc1019970770@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev> <148906.rc1019970770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906#discussion_r1059697168
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -419,7 +419,7 @@ if [ "$action" = edit ]; then
>      exit 1
>  fi
>  
> -SSHOPTS="$NIX_SSHOPTS -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o ControlPersist=60"
> +SSHOPTS=("${SSHOPTS[@]}" '-o' 'ControlMaster=auto' '-o' "ControlPath=${tmpDir}/ssh-%n" '-o' 'ControlPersist=60')

I'd expect setting `NIX_SSHOPTS` would be unsupported, since in many cases this script ignores the original value and simply sets it to something else (for example, `NIX_SSHOPTS=$SSHOPTS runCmd nix-copy-closure --to "$buildHost" "$drv"`). If it is actually supported, I guess I could simply include it unquoted in this line and silence ShellCheck. That way, at least the code would be better, even if it's not perfect.

Alternatively, we could require `NIX_SSHOPTS` to be an array, since we already rely on Bash-only features.
