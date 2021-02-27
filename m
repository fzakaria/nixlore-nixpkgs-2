From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sameboy: 0.13.6 -> 0.14.1
Date: Sat, 27 Feb 2021 23:32:20 +0000
Message-ID: <114583.rc584205049@nixpkgs.nixlore.dev>
In-Reply-To: <114583.patch.5a07a6900072@nixpkgs.nixlore.dev>
References: <114583@nixpkgs.nixlore.dev> <114583.patch.5a07a6900072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114583#discussion_r584205049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/sameboy/default.nix b/pkgs/misc/emulators/sameboy/default.nix
> @@ -2,34 +2,30 @@
> [...]
>    enableParallelBuilding = true;
>    # glib and wrapGAppsHook are needed to make the Open ROM menu work.
>    nativeBuildInputs = [ rgbds glib wrapGAppsHook ];
>    buildInputs = [ SDL2 ];
>  
> -  makeFlags = "CONF=release DATA_DIR=$(out)/share/sameboy/";
> +  makeFlags = [ "CONF=release" "CAN_INSTALL=true" "PREFIX=$(out)"
> +                "DATA_DIR=$(out)/share/sameboy/" ];

```suggestion
  makeFlags = [
    "CAN_INSTALL=true"
    "CONF=release"
    "DATA_DIR=$(out)/share/sameboy/"
    "PREFIX=$(out)"
  ];
```
