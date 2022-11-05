From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Sat, 05 Nov 2022 17:35:05 +0000
Message-ID: <199709.rc1014669542@nixpkgs.nixlore.dev>
In-Reply-To: <199709.rc1014655727@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev> <199709.rc1014655727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#discussion_r1014669542
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-color-manager/default.nix b/pkgs/desktops/gnome/core/gnome-color-manager/default.nix
> @@ -21,11 +21,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gnome-color-manager";
> -  version = "3.32.0";
> +  version = "3.36.0";

Waiting on webkitgtk to test, however:

```
these 3 derivations will be built:
  /nix/store/c3vrpr2a7b6d5r7w462ifvpjq5hhckdi-webkitgtk-2.38.2+abi=4.1.drv
  /nix/store/nsa1p232c7w9v09wza8nwhakbwvag3p4-gnome-online-accounts-3.46.0.drv
  /nix/store/v5y9q60s8zf81jrch00amsnr5sannvly-gnome-control-center-43.1.drv
waiting for lock on '/nix/store/fd5gy1hnifn8rh574wna1cmddj8cfc6l-webkitgtk-2.38.2+abi=4.1-dev', '/nix/store/h57yx3cilsmlnkwppbsp975l8nq8x8cx-webkitgtk-2.38.2+abi=4.1', '/nix/store/mjmqjf9qvpcrmr82n6gbyr4b755rszp2-webkitgtk-2.38.2+abi=4.1-devdoc', '/nix/store/xlx1nzm9ckv4ggj29mr5nqhy04ahdlyz-webkitgtk-2.38.2+abi=4.1-debug'...
```

gnome-control-center has been previously updated to 43.1 which is a recent release which might be compatible with a more recent version of gnome-color-manager; will check upstream while this builds.
