From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: point build at proper pkg-config for cross
Date: Sat, 18 Mar 2023 15:32:57 +0000
Message-ID: <220319.rc1141036343@nixpkgs.nixlore.dev>
In-Reply-To: <220319.patch.d6564c0144cd@nixpkgs.nixlore.dev>
References: <220319@nixpkgs.nixlore.dev> <220319.patch.d6564c0144cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220319#discussion_r1141036343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -28,11 +29,29 @@
> [...]
> +  # qtwebengine expects to find an executable in $PATH which runs on
> +  # the build platform yet knows about the host `.pc` files.  Most
> +  # configury allows setting $PKG_CONFIG to point to an
> +  # arbitrarily-named script which serves this purpose; however QT
> +  # insists that it is named `pkg-config` with no target prefix.  So
> +  # we re-wrap the host platform's pkg-config.
> +  pkg-config-wrapped-without-prefix = stdenv.mkDerivation {
> +    name = "pkg-config-wrapper-without-target-prefix";

```suggestion
    pname = "pkg-config-wrapper-without-target-prefix";
    inherit (buildPackages.pkg-config) version;
```
