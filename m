From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydrus: 497 -> 500
Date: Sat, 10 Sep 2022 09:45:31 +0000
Message-ID: <190204.rc967627665@nixpkgs.nixlore.dev>
In-Reply-To: <190204.patch.482999e6fce6@nixpkgs.nixlore.dev>
References: <190204@nixpkgs.nixlore.dev> <190204.patch.482999e6fce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190204#discussion_r967627665
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -28,9 +28,12 @@ python3Packages.buildPythonApplication rec {
>    nativeBuildInputs = [
>      gobject-introspection
>      python3Packages.poetry-core
> +    python3Packages.pythonRelaxDepsHook
>      wrapGAppsHook
>    ];
>  
> +  pythonRelaxDeps = [ "python-mpv" ];

```suggestion
  # Can be removed in later versions
  # https://gitlab.com/sublime-music/sublime-music/-/issues/343
  pythonRelaxDeps = [ "python-mpv" ];
```
