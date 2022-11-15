From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixes xcb error from qt, had to reenable WrapQtApps
Date: Tue, 15 Nov 2022 21:54:36 +0000
Message-ID: <200782.rc1023295350@nixpkgs.nixlore.dev>
In-Reply-To: <200782@nixpkgs.nixlore.dev>
References: <200782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200782#discussion_r1023295350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -48,9 +48,11 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    qt5.wrapQtAppsHook
>    ];
>  
>    propagatedBuildInputs = with python3Packages; [
> +    libxcb
>      colorama
>      colour
>      gtk3

```suggestion
    colorama
    colour
    gtk3
```
We probably only need libxcb in buildInputs since it will be in the wrapper and not in PYTHONPATH
