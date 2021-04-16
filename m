From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Allow remote building when using flakes
Date: Fri, 16 Apr 2021 09:36:50 +0000
Message-ID: <119540.rc614703573@nixpkgs.nixlore.dev>
In-Reply-To: <119540.patch.fa827f3f6246@nixpkgs.nixlore.dev>
References: <119540@nixpkgs.nixlore.dev> <119540.patch.fa827f3f6246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119540#discussion_r614703573
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -315,11 +358,17 @@ fi
>  
>  tmpDir=$(mktemp -t -d nixos-rebuild.XXXXXX)
>  SSHOPTS="$NIX_SSHOPTS -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o ControlPersist=60"
> +if [ -n "$buildHost" -a -n "$flake" ]; then
> +    buildHostCmd mkdir "$tmpDir"

`$tmpDir` is created on the host running `nixos-rebuild`. While the risk of collision is pretty low, I'd still suggest
```suggestion
    buildHostCmd mkdir -p "$tmpDir"
```
