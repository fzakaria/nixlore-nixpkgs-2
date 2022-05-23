From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add gsettings-desktop-schemas to FHS env
Date: Mon, 23 May 2022 19:55:26 +0000
Message-ID: <173811.rc879818561@nixpkgs.nixlore.dev>
In-Reply-To: <173811.rc878936953@nixpkgs.nixlore.dev>
References: <173811@nixpkgs.nixlore.dev> <173811.rc878936953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173811#discussion_r879818561
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -111,6 +112,9 @@ in buildFHSUserEnv rec {
>      gdk-pixbuf
>      fontconfig
>  
> +    # Hadean Lands dependecies
> +    gsettings-desktop-schemas

I still haven't gotten it to work.

steam-run has a very similar environment, so I used it to test a few things;

```
nix run -f . steam-run -- bash -c export
(...)
declare -x XDG_DATA_DIRS="/nix/store/lmpz9axrfpir2ig76vdl0nddjr3w53gv-desktops/share:/home/addy/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/home/addy/.nix-profile/share:/etc/profiles/per-user/addy/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/run/opengl-driver/share:/run/opengl-driver-32/share"
```

I.e. `/usr/share` is missing.

`gsettings list-schemas` also doesn't show any schemas

The profiles are installed though, so that worked:

```
nix run -f . steam-run -- ls -lah /usr/share/gsettings-schemas
(...)
dr-xr-xr-x 1 nobody nogroup  16 Jan  1  1970 gsettings-desktop-schemas-42.0
dr-xr-xr-x 1 nobody nogroup  16 Jan  1  1970 gtk+3-3.24.33
```
When I add `/usr/share` to `XDG_DATA_DIRS` everything works. Shouldn't it be there by default though?
