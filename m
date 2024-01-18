From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Thu, 18 Jan 2024 19:51:05 +0000
Message-ID: <245089.c1899110617@nixpkgs.nixlore.dev>
In-Reply-To: <245089@nixpkgs.nixlore.dev>
References: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1899110617
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turlando To be clear, the error message you're seeing is a generic error that applies to any critical failure in initrd, so you're experience a separate issue entirely.

Here's the relevant part of the log:

```
gen 18 19:37:27 localhost systemd[1]: Mounting /sysroot...
gen 18 19:37:27 localhost systemd[1]: Starting Rollback system root dataset to empty state...
gen 18 19:37:27 localhost systemd[1]: Mounted /sysroot.
gen 18 19:37:27 localhost systemd[1]: Reached target Initrd Root File System.
gen 18 19:37:27 localhost systemd[1]: Mounting /sysroot/nix...
gen 18 19:37:27 localhost systemd[1]: Starting Mountpoints Configured in the Real Root...
gen 18 19:37:27 localhost systemd-sysroot-fstab-check[374]: /sysroot should be mounted in the initrd, will request daemon-reload.
gen 18 19:37:27 localhost systemd[1]: ephemeral-root.service: Deactivated successfully.
gen 18 19:37:27 localhost systemd[1]: Finished Rollback system root dataset to empty state.
gen 18 19:37:27 localhost systemd[1]: Reloading requested from client PID 374 ('systemd-fstab-g') (unit initrd-parse-etc.service)...
gen 18 19:37:27 localhost systemd[1]: Reloading...
gen 18 19:37:27 localhost mount[373]: mount: /sysroot/nix: mount point does not exist.
gen 18 19:37:27 localhost mount[373]:        dmesg(1) may have more information after failed mount system call.
```

When `mount` goes to mount `/sysroot/nix`, it's finding that the mountpoint doesn't exist. It looks to me like your `ephemeral-root.service` is racing with `sysroot-nix.mount`. So systemd creates the mountpoint like normal, but before `mount` actually occurs, the rollback is reverting `sysroot` to an empty directory which is getting rid of the `nix` subdirectory.

You should order `ephemeral-root.service` before `sysroot.mount`. You can either do this by adding `x-systemd.after=ephemeral-root.service` to the file system options for `/`, or you can put `before = ["sysroot.mount"];` on `ephemeral-root`.
