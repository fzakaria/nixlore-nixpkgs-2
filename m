From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-initrd does not follow symlinks in `init`
Date: Mon, 06 Mar 2023 00:13:05 +0000
Message-ID: <219767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219767
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `initrd-nixos-activation` script does not (consistently) follow symlinks in the `init=` parameter, which it uses to locate the system closure to activate.

This breaks when used with `boot.loader.generationsDir`, which creates a `/boot/default/init` symlink. When the kernel command line has `init=/boot/default/init`, the script looks for `/boot/default/prepare-root`, which does not exist.

~(**Workaround:** generationsDir users can pass `init=/boot/default/system/init` instead.)~ **Update:** That doesn't work either.

### Steps To Reproduce

1. `boot.initrd.systemd.enable = true`
2. `boot.loader.generationsDir.enable = true`
3. Boot with `init=/boot/default/init`
4. Boot will fail in strange ways, ultimately stemming from `initrd-nixos-activation` not calling `prepare-root`.

### Expected behavior

System should boot successfully when using generationsDir and systemd-initrd together.

### Additional context

Symlink resolution was partially addressed in https://github.com/NixOS/nixpkgs/pull/210505, but only for cases where `prepare-root` is a symlink. Booting also fails if the `init` given is a symlink, or if any part of the path to `init` is an _absolute_ symlink (because filesystems are mounted at `/sysroot`, not `/`).

I took a stab at fixing this in https://github.com/NixOS/nixpkgs/pull/209964/commits/eebf78ca20e20008c0cb60fa2461a1071d0b572d (https://github.com/NixOS/nixpkgs/pull/209964), but it does not handle absolute symlinks correctly. Since generationsDir creates absolute symlinks to `/boot`, this fix alone does not fix compatibility. (https://github.com/NixOS/nixpkgs/pull/198728 changes those symlinks to relative, and together the PRs fix the compatibility issue.)

Ideally, the script should follow symlinks in any part of the `init=` param, even if they cross filesystems. One option is to resolve the links inside the chroot. I couldn't figure out a clean way to make this work. (Can we trust that `/sysroot/nix` will have the `realpath` we're looking for? We can't use `/run/current-system` because we're still trying to establish which system that is.)

Another option is to somehow [resolve symlinks relative to a given root](https://unix.stackexchange.com/questions/650794/resolving-paths-with-absolute-symlinks-against-a-base-prefix). (At time of writing, this question has no answers.)

### Notify maintainers

_(guessing based on git log):_

@ElvishJerricco @lilyinstarlight @notgne2 @K900

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219767
