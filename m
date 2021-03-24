From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Wed, 24 Mar 2021 04:29:30 +0000
Message-ID: <100057.c805479865@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-805479865
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23, when using systemd to manage the session (necessary patches are in master but haven't hit unstable yet), I can use the upstream sessions for both x11 and wayland without modification:

```nix
services.xserver.displayManager.sddm.settings.X11.SessionDir =
  "${pkgs.plasma5Packages.plasma-workspace}/share/xsessions";

services.xserver.displayManager.sddm.settings.Wayland.SessionDir =
  "${pkgs.plasma5Packages.plasma-workspace}/share/wayland-sessions";
```

This is admittedly only tried out with a user that already has everything set up, so I don't know if things will break without all the setup handled by our currect launcher script. That just needs to be tested.

**But** this got me thinking. Now that both GNOME and KDE use systemd, we could also start running these various scripts through systemd which of course also allows to share them in a cleaner way.

First we ensure that plasma uses systemd:

```nix
systemd.user.services = {
  plasma-run-with-systemd = {
    description = "Run via systemd";
    wantedBy = [ "basic.target" ];
    environment.XDG_CONFIG_HOME = "$HOME/.config";
    serviceConfig.Type = "oneshot";
    script = ''
      set -eEuo pipefail

      # use systemd to manage the session
      echo -e "[General]\nsystemdBoot=true" > $XDG_CONFIG_HOME/startkderc
    '';
  };
```

Then we run what is currently handled in our session wrapper script:

```nix
  plasma-early-setup = {
    description = "Early Plasma setup";
    wantedBy = [ "graphical-session-pre.target" ];
    environment = {
      XDG_CACHE_HOME = "$HOME/.cache";
      XDG_CONFIG_HOME = "$HOME/.config";
    };
    serviceConfig.Type = "oneshot";
    script = ''
      set -eEuo pipefail

      # The KDE icon cache is supposed to update itself automatically, but it uses
      # the timestamp on the icon theme directory as a trigger. This doesn't work
      # on NixOS because the timestamp never changes. As a workaround, delete the
      # icon cache at login and session activation.
      # See also: http://lists-archives.org/kde-devel/26175-what-when-will-icon-cache-refresh.html
      rm -fv $XDG_CACHE_HOME/icon-cache.kcache

      # xdg-desktop-settings generates this empty file but
      # it makes kbuildsyscoca5 fail silently. To fix this
      # remove that menu if it exists.
      rm -fv ''${XDG_CONFIG_HOME}/menus/applications-merged/xdg-desktop-menu-dummy.menu

      # Qt writes a weird ‘libraryPath’ line to
      # ~/.config/Trolltech.conf that causes the KDE plugin
      # paths of previous KDE invocations to be searched.
      # Obviously using mismatching KDE libraries is potentially
      # disastrous, so here we nuke references to the Nix store
      # in Trolltech.conf.  A better solution would be to stop
      # Qt from doing this wackiness in the first place.
      trolltech_conf="''${XDG_CONFIG_HOME}/Trolltech.conf"
      if [ -e "$trolltech_conf" ]; then
        ${pkgs.gnused}/bin/sed -i "$trolltech_conf" -e '/nix\\store\|nix\/store/ d'
      fi

      # Remove the kbuildsyscoca5 cache. It will be regenerated
      # immediately after. This is necessary for kbuildsyscoca5 to
      # recognize that software that has been removed.
      rm -fv $XDG_CACHE_HOME/ksycoca*

    ${pkgs.plasma5Packages.kservice}/bin/kbuildsycoca5
    '';
  };
};
```

Something like the trolltech.conf patching could also be split into a separate
unit as it applies to all environments in which people could possibly run qt
applications. So one way to deal with this would be to define a
`graphical-early-setup.service` for generic stuff and
`plasma-early-setup.service`, `gnome-early-setup.service`, etc.
