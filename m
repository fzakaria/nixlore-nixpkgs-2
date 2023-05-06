From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publii: init at 0.42.0
Date: Sat, 06 May 2023 14:47:01 +0000
Message-ID: <226522.rc1186706940@nixpkgs.nixlore.dev>
In-Reply-To: <226522.rc1186387908@nixpkgs.nixlore.dev>
References: <226522@nixpkgs.nixlore.dev> <226522.rc1186387908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226522#discussion_r1186706940
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/publii/default.nix b/pkgs/development/web/publii/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    # makeWrapper defaults to makeBinaryWrapper due to wrapGAppsHook
> +    # but we need a shell wrapper specifically for xdg-fix. Make xdg-open overrideable at runtime.
> +    # Electron is trying to open udev via dlopen()
> +    # and for some reason that doesn't seem to be impacted from the rpath.
> +    # Adding udev to LD_LIBRARY_PATH fixes that.
> +    makeShellWrapper $out/opt/${intName}/${intName} $out/bin/${intName} \
> +      "''${gappsWrapperArgs[@]}" \
> +      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \

I got it partially from here: https://github.com/NixOS/nixpkgs/blob/d69661180de00d7284bc1503fa7b61769c82309d/pkgs/applications/misc/1password-gui/linux.nix#L123 and as the errors were similar / the software-stack (electron) is I tried that.

Trying atm. to change it and check if its working/how.
