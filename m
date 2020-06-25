From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Thu, 25 Jun 2020 11:54:07 +0000
Message-ID: <91403.rc445502030@nixpkgs.nixlore.dev>
In-Reply-To: <91403.rc445249867@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.rc445249867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r445502030
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

Then it should IMHO go to `/usr/local/lib/systemd/system` – “System units installed by the administrator” resp. `$(PREFIX)/lib/systemd/system` since administrator does not create them. Packagers would then only change `PREFIX` (Debian distro packagers would also need to override `SYSDDIR=/lib/systemd/system` as per [their manual](http://manpages.ubuntu.com/manpages/groovy/man5/systemd.unit.5.html)).

**Edit:** udev has the same structure ([Debian](http://manpages.ubuntu.com/manpages/groovy/man7/udev.7.html), [non-Debian](https://www.man7.org/linux/man-pages/man7/udev.7.html)). Maybe we should have `rootprefix` like systemd does: https://github.com/systemd/systemd/blob/b7d81d19cc13987319d61782d3b4c7bff8b0b4da/meson.build#L79-L86

```make
PREFIX := /usr/local
# Debian distros use /lib instead of /usr/lib
ROOTPREFIX := $(PREFIX)
BINDIR := $(PREFIX)/bin
UDEVDIR := $(ROOTPREFIX)/lib/udev/rules.d
MODLDIR := $(ROOTPREFIX)/lib/modules-load.d
MODPDIR := /lib/modprobe.d
SYSDDIR := $(ROOTPREFIX)/lib/systemd/system
```

Then normal distros would set `PREFIX=/usr`, NixOS would set `PREFIX=${placeholder "out"}` and Debian would set `PREFIX=/usr ROOTPREFIX=/`. And it would still be installed to `/usr/local` for people calling `make install` manually.

**Edit 2:** According to https://www.freedesktop.org/software/systemd/man/modules-load.d.html, `modules-load.d` supports that too:

> Packages should install their configuration files in `/usr/lib/` (distribution packages) or `/usr/local/lib/` (local installs). Files in `/etc/` are reserved for the local administrator, who may use this logic to override the configuration files installed by vendor packages. It is recommended to prefix all filenames with a two-digit number and a dash, to simplify the ordering of the files.

So the only odd one out is [`modprobe.d`](https://man7.org/linux/man-pages/man5/modprobe.d.5.html). But there it might still be preferable to override the `/lib/xow-blacklist.conf` file installed by package manager (since package manager can repair that). If user administrator sets up their own blacklist in `/etc`, overriding it would not be so painless.
