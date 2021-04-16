From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Allow remote building when using flakes
Date: Fri, 16 Apr 2021 10:43:48 +0000
Message-ID: <119540.rc614742823@nixpkgs.nixlore.dev>
In-Reply-To: <119540.rc614711082@nixpkgs.nixlore.dev>
References: <119540@nixpkgs.nixlore.dev> <119540.rc614711082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119540#discussion_r614742823
X-GitHub-Login: chvp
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

I changed it to use old-style nix commands on the build host. It seemed like the most frictionless change to me.
