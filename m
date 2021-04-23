From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Fri, 23 Apr 2021 02:57:47 +0000
Message-ID: <119986.rc618905439@nixpkgs.nixlore.dev>
In-Reply-To: <119986.patch.e2661b00f7b8@nixpkgs.nixlore.dev>
References: <119986@nixpkgs.nixlore.dev> <119986.patch.e2661b00f7b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986#discussion_r618905439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -15,58 +15,77 @@
> [...]
> +  ''
> +  + optionalString (withWayland) ''
> +    substituteInPlace kicad/kicad.cpp \
> +      --replace "x11" "wayland"
> +    substituteInPlace common/single_top.cpp \
> +      --replace "x11" "wayland"
> +    substituteInPlace  libs/kiplatform/gtk/environment.cpp \
> +      --replace "x11" "wayland"

This could be simplified.

```suggestion
    for f in kicad/kicad.cpp common/single_top.cpp libs/kiplatform/gtk/environment.cpp; do
      substituteInPlace $f --replace "x11" "wayland"
    done
```
