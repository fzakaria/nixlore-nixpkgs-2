From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome extension "ddterm" does not work
Date: Fri, 03 Dec 2021 18:58:55 +0000
Message-ID: <125363.c985755040@nixpkgs.nixlore.dev>
In-Reply-To: <125363@nixpkgs.nixlore.dev>
References: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363#issuecomment-985755040
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After processing, the script looks like this:

```sh
#! /nix/store/l0wlqpbsvh1pgvhcdhw7qkka3d31si7k-bash-5.1-p8/bin/bash -e
export GIO_EXTRA_MODULES='/nix/store/myyrjzc3fna3jqv0pgqygcw88ylppc9r-dconf-0.40.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/myyrjzc3fna3jqv0pgqygcw88ylppc9r-dconf-0.40.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GDK_PIXBUF_MODULE_FILE='/nix/store/g789npw88vm39jwi31wk2s06rrm03z22-librsvg-2.52.3/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
export XDG_DATA_DIRS='/nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/share/gsettings-schemas/gtk+3-3.24.30:/nix/store/4n0yhiv5vxm2lfhl10k3sbwnp0a4n3rv-gsettings-desktop-schemas-41.0/share/gsettings-schemas/gsettings-desktop-schemas-41.0'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/qnv9wm9dryf1k8x7ljy12mxawc25bg8s-gnome-shell-extension-ddterm-24/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec -a "$0" "/nix/store/qnv9wm9dryf1k8x7ljy12mxawc25bg8s-gnome-shell-extension-ddterm-24/share/gnome-shell/extensions/ddterm@amezin.github.com/.com.github.amezin.ddterm-wrapped"  "$@"
```

`vte` does not appear anywhere in this (although I think it should), and consequentially the error does not go away.
