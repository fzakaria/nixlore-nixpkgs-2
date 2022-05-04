From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modem-manager-gui: fix build with meson >= 0.61
Date: Wed, 04 May 2022 02:50:03 +0000
Message-ID: <171462.rc864424973@nixpkgs.nixlore.dev>
In-Reply-To: <171462.patch.ab09393283f1@nixpkgs.nixlore.dev>
References: <171462@nixpkgs.nixlore.dev> <171462.patch.ab09393283f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171462#discussion_r864424973
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -44,6 +45,17 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/debian/modem-manager-gui/-/raw/master/debian/patches/fix-tray-icon.patch";
> +      sha256 = "sha256-9LjCEQl8YfraVlO1W7+Yy7egLAPu5YfnvGvCI3uGFh8=";
> +    })
> +    (fetchpatch {

It will be nice to document what the patch is for with a short comment (same for another patch).

```suggestion
    # Fix build with meson 0.61
    # appdata/meson.build:3:5: ERROR: Function does not take positional arguments.
    (fetchpatch {
```
