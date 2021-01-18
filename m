From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 18 Jan 2021 13:43:20 +0000
Message-ID: <100655.c762259189@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762259189
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bwrap: execve (program): No such file or directory

If you're reporting errors like this, please report the whole log message, with some context, so that we can figure out what is happening and why.

One wild guess here is that your `/lib64/ld-linux-x86-64.so.2` is a symlink to `/nix/store/SOMETHING/ld-linux-x86-64.so.2`, but when pressure-vessel starts a temporary container in which to run `capsule-capture-libs`, it finds that `/nix` is not present in that temporary container.

One thing that might help would be: in `pressure-vessel/bwrap.c`, in `pv_bwrap_bind_usr`, where we make directories like `/bin`, `/sbin` and `/lib*` available in the container, try doing the same for `/nix`. (Look for `"sbin"` and duplicate that line for `"nix"`.)

Another thing that might help would be to run with `PRESSURE_VESSEL_COPY_RUNTIME_INTO=/path/to/SteamLinuxRuntime_soldier/var`, which puts pressure-vessel into a different mode where it uses `bwrap` less, and instead edits a hard-linked "cheap copy" of the runtime, in-place. We have to do that anyway when running in Flatpak, and it has some advantages even outside Flatpak, so it's possible that this mode will become the default at some point. If it helps you on NixOS, then we can make it always go into this mode whenever `/nix` exists, or something.
