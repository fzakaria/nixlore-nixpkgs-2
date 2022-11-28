From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polychromatic: fix qt5 wrapper to contain all required libraries
Date: Mon, 28 Nov 2022 01:00:11 +0000
Message-ID: <202449.rc1033046168@nixpkgs.nixlore.dev>
In-Reply-To: <202449.patch.f35d4556c20d@nixpkgs.nixlore.dev>
References: <202449@nixpkgs.nixlore.dev> <202449.patch.f35d4556c20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202449#discussion_r1033046168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -41,32 +43,39 @@ python3Packages.buildPythonApplication rec {
>      scripts/build-styles.sh
>    '';

```suggestion
  nativeBuildInputs = with python3Packages; [
    gettext
    gobject-introspection
    meson
    ninja
    sassc
    wrapGAppsHook
    qt5.wrapQtAppsHook
  ];

```
