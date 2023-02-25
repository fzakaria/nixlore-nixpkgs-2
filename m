From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 13:26:37 +0000
Message-ID: <218182.rc1117925199@nixpkgs.nixlore.dev>
In-Reply-To: <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev> <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#discussion_r1117925199
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/click/default.nix b/pkgs/development/tools/click/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r {bin,click_package,build,lib} $out
> +    # cp -r . $out
> +  '';
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(--prefix GI_TYPELIB_PATH : "${placeholder "out"}/lib/click" --prefix LD_LIBRARY_PATH : "${placeholder "out"}/lib")

1. `GI_TYPELIB_PATH` value is wrong, `wrapGAppsHook` sets this to `gobject-introspection>/lib/girepository-1.0:<libgee>/lib/girepository-1.0:<json-glib>/lib/girepository-1.0:<click>/lib/girepository-1.0`
2. Redundant since you added `wrapGAppsHook`, which will correctly apply this wrapping on its own. Only `LD_LIBRARY_PATH` is necessary here.
```suggestion
    makeWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${placeholder "out"}/lib")
```
