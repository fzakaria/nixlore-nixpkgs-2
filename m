From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 09:25:24 +0000
Message-ID: <125180.c851975159@nixpkgs.nixlore.dev>
In-Reply-To: <125180@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#issuecomment-851975159
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I decided to try this approach:

```
executable = stdenv.mkDerivation {
            name = "gnome-flashback-${wmName}";
            nativeBuildInputs = [ wrapGAppsHook ];
            buildInputs = [ gnome-panel gnome.gnome-flashback ] ++ panelPackages;
            dontWrapGApps = true; # we only want $gappsWrapperArgs here

            buildCommand = ''
              makeWrapper ${executableUnwrapped} $out \
                "''${gappsWrapperArgs[@]}" \
                --set NIX_GNOME_PANEL_MODULESDIR ${panelModulesEnv}/lib/gnome-panel/modules \
                --prefix XDG_DATA_DIRS : "${wmApplication}/share:${gnomeSession}/share"
            '';
          };
```

I hoped that it would put `${gnome-flashback}/share`, `${gnome-panel}/share` and `${gnome-applets}/share/gsettings-schemas` in `XDG_DATA_DIRS` automatically because they're in `buildInputs`, but it doesn't seem to be the case. What should I do here?

It produces:

```
#! /nix/store/a4yw1svqqk4d8lhwinn9xp847zz9gfma-bash-4.4-p23/bin/bash -e
export GIO_EXTRA_MODULES='/nix/store/9jhw8a28cc48lnz1hbygx8ivrys7hzva-dconf-0.40.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/9jhw8a28cc48lnz1hbygx8ivrys7hzva-dconf-0.40.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export NIX_GNOME_PANEL_MODULESDIR='/nix/store/y33zgdfzl24bzhpa2068g09ha2v5pycx-panel-modules-env/lib/gnome-panel/modules'
export XDG_DATA_DIRS='/nix/store/26m6vpb1bkq63vv97rvlv77wgn2615i2-gnome-flashback-metacity-wm/share:/nix/store/zzb39x2g7inxfmprycbswbqh71m03911-gnome-flashback-metacity-gnome-session/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec "/nix/store/540r6gwpf46wa537mggc5zbw1mhbypny-gnome-flashback-metacity-unwrapped"  "$@"
```
