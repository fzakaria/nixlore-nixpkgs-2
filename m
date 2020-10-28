From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 28 Oct 2020 14:59:14 +0000
Message-ID: <100655.c717991379@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-717991379
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it makes sense for pressure vessel to launch proton with an `LD_LIBRARY_PATH` containing all the runtime libdirs, as the host `ld-linux.so` in general can't be expected to know the debian multiarch layout?

The host `ld-linux.so` doesn't need to know the Debian multiarch layout, as long as it knows the `/etc/ld.so.cache` path that is hard-coded in upstream glibc, and looks there for a `{ SONAME => path }` map. We had assumed that things that are hard-coded in upstream glibc are more or less portable between glibc systems.

Unfortunately for this approach, your glibc doesn't read `/etc/ld.so.cache`, because it has been patched to read `/nix/<a path we can't predict>/etc/ld.so.cache` instead...

In the longer term we want to become *less* reliant on `LD_LIBRARY_PATH`, and *more* reliant on generating our own `/etc/ld.so.cache` (from the list of paths that we know we want to search), because games have a habit of messing with the `LD_LIBRARY_PATH` in ways that happen to work on typical systems but fail horribly if the `LD_LIBRARY_PATH` is the only way you can find libraries. That might also be a bit faster.

I think what we would need to do for that to work on NixOS is to find your glibc in `/nix`, traverse upwards until we get to its `${prefix}`, mount a tmpfs on `${prefix}/etc`, and make `${prefix}/etc/ld.so.cache` a symlink to `/etc/ld.so.cache`. Or, you could maybe try doing the same in your outer `bwrap`?
