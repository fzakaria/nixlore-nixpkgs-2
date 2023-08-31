From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Thu, 31 Aug 2023 21:57:12 +0000
Message-ID: <249388.c1701836361@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-1701836361
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my Pi4:

I had no luck with `reboot=efi`, `reboot=bios`, `reboot=acpi`, or `reboot=pci`.

To try to help debug, based on https://www.freedesktop.org/software/systemd/man/systemd-poweroff.service.html, I added:
```nix
boot.kernelParams = [
      "systemd.log_level=debug"
      "systemd.log_target=kmsg"
      "log_buf_len=1M"
      "enforcing=0"
    ];
 systemd.shutdown."debug.sh" = pkgs.writeScript "debug.sh" ''
      #!/bin/sh
      mount -o remount,rw /
      dmesg > /shutdown-log.txt
      mount -o remount,ro /
      reboot
    '';
```
I don't see anything super interesting in the resulting `shutdown-log.txt`, the last few lines are below.

shutdown-log.txt
```
[  134.797395] systemd-shutdown[1]: Sending SIGTERM to remaining processes...
[  134.811511] systemd-journald[1002]: Received SIGTERM from PID 1 (systemd-shutdow).
[  134.811555] systemd-journald[1002]: Exit event sources are now pending.
[  134.811636] (udev-worker)[3471]: Unload kernel module index.
[  134.811643] (udev-worker)[3474]: Unload kernel module index.
[  134.811649] (udev-worker)[3585]: Unload kernel module index.
[  134.811862] (udev-worker)[3471]: Unloaded link configuration context.
[  134.811903] (udev-worker)[3474]: Unloaded link configuration context.
[  134.811925] (udev-worker)[3585]: Unloaded link configuration context.
[  134.812608] systemd-journald[1002]: systemd-journald stopped as PID 1002 for the system.
[  134.826442] systemd-udevd[1022]: Worker [3474] exited.
[  134.826571] systemd-udevd[1022]: Worker [3585] exited.
[  134.826652] systemd-udevd[1022]: Worker [3471] exited.
[  134.827909] systemd-udevd[1022]: Unload kernel module index.
[  134.828112] systemd-udevd[1022]: Unloaded link configuration context.
[  134.830508] systemd-shutdown[1]: Sending SIGKILL to remaining processes...
[  134.844160] systemd-shutdown[1]: Unmounting file systems.
[  134.845241] systemd-shutdown[1]: Successfully forked off '(sd-remount)' as PID 3589.
[  134.845880] (sd-remount)[3589]: Remounting '/nix/store' read-only with options 'xattr,posixacl'.
[  134.858666] systemd-shutdown[1]: Successfully forked off '(sd-remount)' as PID 3590.
[  134.859273] (sd-remount)[3590]: Remounting '/nix' read-only with options 'xattr,posixacl'.
[  134.861580] systemd-shutdown[1]: Successfully forked off '(sd-remount)' as PID 3591.
[  134.862179] (sd-remount)[3591]: Remounting '/' read-only with options 'xattr,posixacl'.
[  134.864932] systemd-shutdown[1]: All filesystems unmounted.
[  134.864948] systemd-shutdown[1]: Deactivating swaps.
[  134.865060] systemd-shutdown[1]: All swaps deactivated.
[  134.865070] systemd-shutdown[1]: Detaching loop devices.
[  134.867315] systemd-shutdown[1]: All loop devices detached.
[  134.867328] systemd-shutdown[1]: Stopping MD devices.
[  134.867548] systemd-shutdown[1]: All MD devices stopped.
[  134.867558] systemd-shutdown[1]: Detaching DM devices.
[  134.867758] systemd-shutdown[1]: All DM devices detached.
[  134.867769] systemd-shutdown[1]: All filesystems, swaps, loop devices, MD devices and DM devices detached.
[  134.868302] systemd-shutdown[1]: Successfully forked off '(sd-executor)' as PID 3592.
[  134.876841] (sd-executor)[3592]: Successfully forked off '(direxec)' as PID 3593.
[  134.877526] (sd-executor)[3592]: Successfully forked off '(direxec)' as PID 3594.
[  134.894544] (sd-executor)[3592]: /nix/store/2159n1jib47g4g310jmi2dn0kc7yab60-system-shutdown/mdadm.shutdown succeeded.
```
