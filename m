From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Allow remote building when using flakes
Date: Fri, 16 Apr 2021 09:32:20 +0000
Message-ID: <119540.rc614700625@nixpkgs.nixlore.dev>
In-Reply-To: <119540.patch.fa827f3f6246@nixpkgs.nixlore.dev>
References: <119540@nixpkgs.nixlore.dev> <119540.patch.fa827f3f6246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119540#discussion_r614700625
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -214,6 +214,49 @@ nixBuild() {
> [...]
> +                ;;
> +              *)
> +                buildArgs+=("$i")
> +                ;;
> +            esac
> +        done
> +
> +        local drv="$(nix "${flakeFlags[@]}" eval "${attr}.drvPath" "${evalArgs[@]}" "${extraBuildArgs[@]}" | tr -d '"')"

There is `nix eval --raw`.
```console
$ nix eval --expr '"hello"'
"hello"
$ nix eval --raw --expr '"hello"'
hello
```
```suggestion
        local drv="$(nix "${flakeFlags[@]}" eval --raw "${attr}.drvPath" "${evalArgs[@]}" "${extraBuildArgs[@]}")"
```
