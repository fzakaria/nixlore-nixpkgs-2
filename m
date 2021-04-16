From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Allow remote building when using flakes
Date: Fri, 16 Apr 2021 09:59:10 +0000
Message-ID: <119540.rc614717733@nixpkgs.nixlore.dev>
In-Reply-To: <119540.rc614711082@nixpkgs.nixlore.dev>
References: <119540@nixpkgs.nixlore.dev> <119540.rc614711082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119540#discussion_r614717733
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -214,6 +214,49 @@ nixBuild() {
> [...]
> +            esac
> +        done
> +
> +        local drv="$(nix "${flakeFlags[@]}" eval --raw "${attr}.drvPath" "${evalArgs[@]}" "${extraBuildArgs[@]}")"
> +        if [ -a "$drv" ]; then
> +            NIX_SSHOPTS=$SSHOPTS nix "${flakeFlags[@]}" copy --derivation --to "ssh://$buildHost" "$drv"
> +            # The 'nix-command flakes' part in "${flakeFlags[@]}" is seen as two separate args over SSH
> +            buildHostCmd nix --experimental-features "'nix-command flakes'" build "${buildArgs[@]}" --out-link "${tmpDir}/result" "$drv"

There is already code that builds the latest Nix before attempting to rebuild to exactly avoid that situation, however, currently that is limited to the local machine.

https://github.com/NixOS/nixpkgs/blob/37f8212780cb360de213cfd7dda48c0c8fa80eab/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L356-L392
