From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 19 Oct 2020 13:08:51 +0000
Message-ID: <100655.c712144580@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-712144580
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyanloutre, to clarify, if you apply these two workarounds (both of which are entirely unsupported and are done at your own risk, but they provide useful information):

* generate `/etc/ld.so.cache`
* hack the `_start-container-in-background` script to add `--filesystem=/nix` next to the other `--filesystem` options

is that sufficient to make Proton 5.13 work? (I suspect the answer is no, but I hope I'm wrong.)

> How to permanently add the `--filesystem=/nix` option to steam bwrap

If it's that simple, then we can do the equivalent of that in the pressure-vessel source code. Making pressure-vessel work on non-FHS host distributions is not really on the radar right now (we have higher-priority issues to deal with, and fixes that apply to FHS distributions like Ubuntu benefit a lot more people than fixes for individual non-FHS distributions); but making a one-line change to share an extra filesystem has such a good effort/result and risk/result ratio that we can probably sneak it in to a future release anyway.

I'm not familiar with NixOS, except knowing that it's non-FHS. What's in `/nix`? Does it contain executables, libraries and static data belonging to OS-level packages, like `/usr` on a FHS system? Or does it contain system-specific variable data, like `/etc`, `/var` and `/run` on a FHS system? Or does it contain user data, like `/home` and `/srv` on a FHS system? Or some mixture of those?

If `/nix` only contains things that are reasonably similar to a FHS system's `/usr`, then we can certainly share it in the same situations where we'd share `/usr`.

If there are symbolic links into `/nix` from locations like `/usr` and `/lib`, are they absolute (`/lib/foo -> /nix/path/to/foo`), or relative (`/lib/foo -> ../nix/path/to/foo`), or a mixture? (This affects where we have to put it in the container to make it work: `/nix`, or `/run/host/nix`, or both.)

> How to generate the `/etc/ld.so.cache` file

Where does a NixOS system normally keep its `ld.so` cache, and where will NixOS' glibc look for it?

Handling this "nicely" is likely to need C source code changes in libcapsule and pressure-vessel. See https://github.com/ValveSoftware/steam-runtime/issues/230#issuecomment-712133364 and https://gitlab.collabora.com/vivek/libcapsule/-/merge_requests/40 - the exact paths involved on Exherbo and NixOS are almost certainly different, but the general idea will be the same.

We do not have the resources to support non-FHS distros, but I'm hoping to get infrastructure in place in the C code so that distro developers can contribute a patch that adds their filesystems/ld.so.cache/etc. to a reasonably obvious list (probably with Exherbo as the initial example, just because someone has already told me how it works).
