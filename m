From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: init at 22.06.1
Date: Wed, 10 Nov 2021 16:01:34 +0000
Message-ID: <126481.rc746737009@nixpkgs.nixlore.dev>
In-Reply-To: <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
References: <126481@nixpkgs.nixlore.dev> <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126481#discussion_r746737009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
> @@ -0,0 +1,45 @@
> [...]
> +      --prefix XDG_DATA_DIRS : "${ lib.makeSearchPath "share" [ gdk-pixbuf librsvg shared-mime-info ] }"
> +    )
> +    declare -a makeWrapperArgs=(
> +      --prefix PATH : "${lib.makeBinPath runtimeDeps}"
> +    )
> +    declare -a makeWrapperArgsWithGApps=("''${makeWrapperArgs[@]}" "''${gappsWrapperArgs[@]}")
> +    wrapProgram "$out/bin/timeshift" "''${makeWrapperArgs[@]}"
> +    wrapProgram "$out/bin/timeshift-gtk" "''${makeWrapperArgsWithGApps[@]}"

```suggestion
    declare -a makeWrapperArgs=(
      --prefix PATH : "${lib.makeBinPath runtimeDeps}"
    )
    gappsWrapperArgs+=(
      # Thumbnailers
      --prefix XDG_DATA_DIRS : "${ lib.makeSearchPath "share" [ gdk-pixbuf librsvg shared-mime-info ] }"
      ${makeWrapperArgs[@]}
    )
    wrapProgram "$out/bin/timeshift" "''${makeWrapperArgs[@]}"
    wrapProgram "$out/bin/timeshift-gtk" "''${gappsWrapperArgs[@]}"
```
