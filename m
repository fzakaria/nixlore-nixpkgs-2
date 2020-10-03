From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sat, 03 Oct 2020 23:34:38 +0000
Message-ID: <98316.rc499190593@nixpkgs.nixlore.dev>
In-Reply-To: <98316.rc499173914@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev> <98316.rc499173914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#discussion_r499190593
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gdm/default.nix b/pkgs/desktops/gnome-3/core/gdm/default.nix
> @@ -59,7 +59,13 @@ stdenv.mkDerivation rec {
>      echo #!/bin/sh > build-aux/find-x-server.sh
>      echo "echo ${stdenv.lib.getBin xorg.xorgserver}/bin/X" >> build-aux/find-x-server.sh
>      patchShebangs build-aux/find-x-server.sh
> -  '';
> +  '' +
> +  # fix a typo in data/meson.build
> +  ''
> +    substituteInPlace data/meson.build \

It won't apply:

```
applying patch /nix/store/ch0748yx0lm6q8a05nsqirw7iwqm729m-a798460abcba6e3257bf83441dd2b5aa53491646.diff
patching file data/meson.build
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
```

No idea why...
