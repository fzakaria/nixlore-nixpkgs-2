From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Allow remote building when using flakes
Date: Fri, 16 Apr 2021 09:55:38 +0000
Message-ID: <119540.rc614715420@nixpkgs.nixlore.dev>
In-Reply-To: <119540.rc614711082@nixpkgs.nixlore.dev>
References: <119540@nixpkgs.nixlore.dev> <119540.rc614711082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119540#discussion_r614715420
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

I don't think that's true? As I understand it, `nixos-rebuild` uses it's own `nix` by default. I guess it could be documented for when `--no-build-nix`, `--build-host` and flakes are combined, but that seems like a rare use-case.
