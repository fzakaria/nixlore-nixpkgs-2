From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 09:00:32 +0000
Message-ID: <97051.c687575005@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687575005
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat libudev is in `aliases.nix`, because it was used at some point (and changed to an alias in April 2018) Nothing inside nixpkgs itself is using it at this point (it'd fail ofborg eval checks too).

I'm talking about the

```
udev = systemd; # TODO: move to aliases.nix
```

in `all-packages.nix` (at around L18299).

We currently use `systemd` and `udev` attributes pointing to the identical derivation, which is bad. We don't really know what really needs full systemd, and what only needs the udev bits.

Instead of moving this to `aliases.nix` (as suggested by the comment), and by this, having to replace `udev` with `systemd` everywhere, I'd rather like to see the `udev` attribute being a proper derivation providing a `libudev.so` in its `udev.lib` output (and `*udev.pc` and `libudev.h` in the `udev.dev` output) .

Of course we'd need to verify packages still build after that change (as things like lvm2 also want to see the `*systemd.pc` file, not the `*udev.pc` file - which might be an upstream bug).

In the longer run, having packages who only really need udev to declare `udev` as a build input seems much more desirable, both for closure sizes as well as cyclic dependency problems.

I don't think resurrecting `libudev` from `aliases.nix`, and using it inside nixpkgs as well as the `systemd` and `udev` attribute is desirable.

@andersk I don't really understand your comment. Why couldn't we (re-)symlink `libudev.so.1` inside the systemd derivation to the `udev.lib` location? Why would we need this in first place? Other applications wanting to link against `libudev.so` could just ask pkgconfig, and get a location from the `udev.lib` output back?
If we need to still provide symlinks, why would they be incompatible?

On the other side, why do we need to provide `libsystemd-shared-246.so` in any `udev` output? Reading https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687133750, ninja might need to intermediately compile `libsystemd_static` to produce `libudev.so.1`, but the `libsystemd.a` file  shouldn't need to be in the `udev` output, should it?
