From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: init at 1.2
Date: Wed, 09 Aug 2023 16:06:22 +0000
Message-ID: <248147.rc1288834894@nixpkgs.nixlore.dev>
In-Reply-To: <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
References: <248147@nixpkgs.nixlore.dev> <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248147#discussion_r1288834894
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waypaper/default.nix b/pkgs/applications/misc/waypaper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    wrapGAppsHook
> +  ];
> +  doCheck = false;
> +  dontWrapGApps = true;
> +    preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    '';
> +  meta = with lib; {

1. The inputs tend to have the order `nativeBuild` -> `build` -> `propagatedBuild`.
2. It's too squished together, lacking empty lines for visibility.
3. `preFixup` has bad indentation.
4. I think using `with python3.pkgs` for the `propagatedBuildInputs` is better in case more get added later on.

```suggestion
  nativeBuildInputs = [
    gobject-introspection
    wrapGAppsHook
  ];

  propagatedBuildInputs = with python3.pkgs; [
    pygobject3
  ];

  doCheck = false;

  dontWrapGApps = true;

  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';

  meta = with lib; {
```
