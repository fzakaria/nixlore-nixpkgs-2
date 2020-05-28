From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Thu, 28 May 2020 20:32:49 +0000
Message-ID: <89118.c635591608@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#issuecomment-635591608
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's something I was trying based on [carp](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/carp/default.nix):

```nix

{ lib
, fetchFromGitHub
, haskellPackages
, pango
, cairo
, gtk3
, gobject-introspection
, libxml2
}:

haskellPackages.mkDerivation rec {
  pname = "linux-notification-center";
  version = "1.7.2";

  src = fetchFromGitHub {
    owner = "phuhl";
    repo = builtins.replaceStrings ["-"] ["_"] pname;
    rev = version;
    sha256 = "1j3j9m7hhrq9jk95kpf458dimy08xp7nxd47na6nmcvybdv4kgq8";
  };

  buildDepends = [
    # cairo
    pango
    gtk3
    gobject-introspection
    libxml2
  ];

  executableHaskellDepends = with haskellPackages; [
    ConfigFile
    cairo
    dbus
    gi-gdk
    gi-gdkpixbuf
    gi-gio
    gi-gtk
    gtk3
    hdaemonize
    here
    hgettext
    lens
    setlocale
    system-locale
    tuple
  ];

  isExecutable = true;

  description = "A notification daemon/center for linux";
  homepage = https://github.com/phuhl/linux_notification_center;
  license = lib.licenses.bsd3;
  maintainers = with lib.maintainers; [ pacman99 ];
  platforms = lib.platforms.linux;
  
}
```

but system-locale is broken so I didn't get past there. Seems like `time` in nixpkgs is the wrong version for `system-locale`.

Also I only found one other package using `haskellPackages.mkDerivation` like this, [taskell](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/taskell/default.nix) and even taskell is in `configuration-hackage2nix.yaml` (note: might need to remove the nix derivation in favor of the hackage2nix stuff?)
