From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Fri, 28 Jan 2022 14:04:36 +0000
Message-ID: <156858.c1024254184@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1024254184
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that we don't want to support multiple systemd flavors, and I'm not sure we need to, because systemd seems to handle missing polkit at runtime just fine. I checked several different distros and polkit is optional in their respective systemd packaging, so we're hardly creating a precedent here.

- Optional dependency in Archlinux
  https://github.com/archlinux/svntogit-packages/blob/packages/systemd/trunk/PKGBUILD#L167

- Suggested dependency in Debian/Ubuntu
  https://packages.debian.org/de/sid/systemd
  https://packages.ubuntu.com/impish/systemd

- Optional via USEFLAG in Gentoo
  https://packages.gentoo.org/packages/sys-apps/systemd
  though that removes polkit also at buildtime

- Couldn't make out how Fedora references polkit from their systemd package.

My servers also don't have udisks2 enabled, which at this point also gets enabled by several desktop managers. It's a common scenario to mount your USB devices manually, it's not a biggie really. Most of the machines I deploy are also VMs, where I couldn't even deploy a USB stick easily.

```
❯ rg "services\.udisks2\.enable = true" -l
tests/udisks2.nix
modules/services/x11/desktop-managers/enlightenment.nix
modules/services/x11/desktop-managers/xfce.nix
modules/services/x11/desktop-managers/plasma5.nix
modules/services/x11/desktop-managers/gnome.nix
modules/services/x11/desktop-managers/cinnamon.nix
modules/services/x11/desktop-managers/pantheon.nix
modules/services/misc/devmon.nix
```

Also for most of my server a simple truth is that they don't have any unprivileged interactive users, so I don't see the point in having a privilege elevation framework available, that no deployed service should ever be able to use.
