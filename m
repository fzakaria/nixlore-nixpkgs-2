From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Construct SSH options using arrays
Date: Sun, 01 Jan 2023 02:31:51 +0000
Message-ID: <148906.rc1059698181@nixpkgs.nixlore.dev>
In-Reply-To: <148906.rc1019970770@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev> <148906.rc1019970770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906#discussion_r1059698181
X-GitHub-Login: andersk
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

> I'd expect setting `NIX_SSHOPTS` would be unsupported, since in many cases this script ignores the original value and simply sets it to something else (for example, `NIX_SSHOPTS=$SSHOPTS runCmd nix-copy-closure --to "$buildHost" "$drv"`).

That happens after it’s already set `SSHOPTS` based on the user’s `NIX_SSHOPTS`.

> Alternatively, we could require `NIX_SSHOPTS` to be an array, since we already rely on Bash-only features.

An array can’t be stored in the environment. If you try to `export` an array from Bash, the child process sees a string.

That brings up another problem: when this script does set `NIX_SSHOPTS`, it does so for the benefit of `nix-copy-closure`, which splits it by spaces and is not compatible with Bash’s stringification of arrays.

(Now, it only _succeeds_ at propagating `NIX_SSHOPTS` to `nix-copy-closure` if `NIX_SSHOPTS` was already exported…)
