From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publii: init at 0.42.0
Date: Fri, 05 May 2023 18:18:44 +0000
Message-ID: <226522.rc1186381842@nixpkgs.nixlore.dev>
In-Reply-To: <226522.patch.c55f97b61669@nixpkgs.nixlore.dev>
References: <226522@nixpkgs.nixlore.dev> <226522.patch.c55f97b61669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226522#discussion_r1186381842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/publii/default.nix b/pkgs/development/web/publii/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  preFixup = ''
> +    # makeWrapper defaults to makeBinaryWrapper due to wrapGAppsHook
> +    # but we need a shell wrapper specifically for xdg-fix. Make xdg-open overrideable at runtime.
> +    # Electron is trying to open udev via dlopen()
> +    # and for some reason that doesn't seem to be impacted from the rpath.
> +    # Adding udev to LD_LIBRARY_PATH fixes that.
> +    makeShellWrapper $out/opt/${intName}/${intName} $out/bin/${intName} \

```suggestion
    makeShellWrapper $out/opt/Publii/Publii $out/bin/Publii \
```
having the files in opt is not that nice but works
