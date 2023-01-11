From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] catppuccin-papirus-folders: init at unstable-2022-12-04
Date: Wed, 11 Jan 2023 16:11:04 +0000
Message-ID: <207211.rc1067184190@nixpkgs.nixlore.dev>
In-Reply-To: <207211.r1244186836@nixpkgs.nixlore.dev>
References: <207211@nixpkgs.nixlore.dev> <207211.r1244186836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207211#discussion_r1067184190
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-papirus-folders/default.nix b/pkgs/data/icons/catppuccin-papirus-folders/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    cp -r ${papirus-icon-theme}/share/icons/Papirus $out/share/icons
> +    chmod -R u+rw $out
> +    cp -r src/* $out/share/icons/Papirus
> +    for theme in $out/share/icons/*; do
> +        ${bash}/bin/bash ./papirus-folders -t $theme -o -C cat-${flavor}-${accent}
> +        gtk-update-icon-cache --force $theme
> +    done
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/icons
    cp -r --no-preserve=mode ${papirus-icon-theme}/share/icons/Papirus $out/share/icons
    cp -r src/* $out/share/icons/Papirus
    for theme in $out/share/icons/*; do
        USER_HOME=$HOME DISABLE_UPDATE_ICON_CACHE=1 \
          ./papirus-folders -t $theme -o -C cat-${flavor}-${accent}
        gtk-update-icon-cache --force $theme
    done

    runHook postInstall
  '';
```

Notes:
* Using `--no-preserve=mode` on `cp` is clearer in intention than `chmod -R u+rw`
* You no longer need to start the script with explicit `bash` if you `patchShebangs` (although using something like that in `nativeBuildInputs` instead of string interpolation is better if it's something that `patchShebangs` won't help)
* Set env vars to avoid `getent` usage (since that's pretty meaningless in the build sandbox anyway)
* When overriding a phase like `installPhase`, make sure to run the pre/post hooks too
