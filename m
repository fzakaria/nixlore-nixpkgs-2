From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add more replacements
Date: Fri, 20 Jan 2023 19:59:26 +0000
Message-ID: <204287.rc1082992033@nixpkgs.nixlore.dev>
In-Reply-To: <204287.rc1082990854@nixpkgs.nixlore.dev>
References: <204287@nixpkgs.nixlore.dev> <204287.rc1082990854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204287#discussion_r1082992033
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -32,13 +32,17 @@ with lib;
> [...]
> +      graphviz = super.graphviz-nox;
>        gst_all_1 = super.gst_all_1 // {
>          gst-plugins-base = super.gst_all_1.gst-plugins-base.override { enableX11 = false; };
>        };
> -      gpsd = super.gpsd.override { guiSupport = false; };
>        imagemagick = super.imagemagick.override { libX11Support = false; libXtSupport = false; };
>        imagemagickBig = super.imagemagickBig.override { libX11Support = false; libXtSupport = false; };
> +      libdevil = super.libdevil-nox;

changing this back to

```nix
  libdevil-nox = callPackage ../development/libraries/libdevil {
    inherit (darwin.apple_sdk.frameworks) OpenGL;
    withXorg = false;
  };
```
will work
