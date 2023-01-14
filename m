From: "ethnt" <ethnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting and unsetting `boot.binfmt.emulatedSystems` with a value produces an invalid `systemd-binfmt` unit file
Date: Sat, 14 Jan 2023 23:08:29 +0000
Message-ID: <210783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210783
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I set `boot.binfmt.emulatedSystems` to have a value (other than `[ ]`), and then back to `[ ]`, I end up with an invalid unit file error on the host. Trying to start the service gives me this error:

```console
# systemctl status systemd-binfmt.service
○ systemd-binfmt.service
     Loaded: bad-setting (Reason: Unit systemd-binfmt.service has a bad unit file setting.)
     Active: inactive (dead)

Jan 14 17:56:49 matrix systemd[1]: Finished Set Up Additional Binary Formats.
Jan 14 17:57:43 matrix systemd[1]: Stopping Set Up Additional Binary Formats...
Jan 14 17:57:43 matrix systemd[1]: systemd-binfmt.service: Deactivated successfully.
Jan 14 17:57:43 matrix systemd[1]: Stopped Set Up Additional Binary Formats.
Jan 14 17:57:43 matrix systemd[1]: systemd-binfmt.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
Jan 14 17:57:43 matrix systemd[1]: systemd-binfmt.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
Jan 14 17:57:48 matrix systemd[1]: systemd-binfmt.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
Jan 14 17:57:48 matrix systemd[1]: systemd-binfmt.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
Jan 14 17:57:48 matrix systemd[1]: systemd-binfmt.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
Jan 14 18:01:53 matrix systemd[1]: systemd-binfmt.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
```

**Working** `systemd-binfmt.service` with `emulatedSystems` set to `[ "aarch64-linux" ]`:

```console
# /etc/systemd/system/systemd-binfmt.service
#  SPDX-License-Identifier: LGPL-2.1-or-later
#
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

[Unit]
Description=Set Up Additional Binary Formats
Documentation=man:systemd-binfmt.service(8) man:binfmt.d(5)
Documentation=https://www.kernel.org/doc/html/latest/admin-guide/binfmt-misc.html
Documentation=https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems
DefaultDependencies=no
Conflicts=shutdown.target
After=proc-sys-fs-binfmt_misc.automount
After=proc-sys-fs-binfmt_misc.mount
After=local-fs.target
Before=sysinit.target shutdown.target
ConditionPathIsReadWrite=/proc/sys/
ConditionDirectoryNotEmpty=|/lib/binfmt.d
ConditionDirectoryNotEmpty=|/usr/lib/binfmt.d
ConditionDirectoryNotEmpty=|/usr/local/lib/binfmt.d
ConditionDirectoryNotEmpty=|/etc/binfmt.d
ConditionDirectoryNotEmpty=|/run/binfmt.d

[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/nix/store/sf1qmjj1im2xnmdvcpghq2h5b06z5rz2-systemd-251.7/lib/systemd/systemd-binfmt
ExecStop=/nix/store/sf1qmjj1im2xnmdvcpghq2h5b06z5rz2-systemd-251.7/lib/systemd/systemd-binfmt --unregister
TimeoutSec=90s

# /nix/store/n9iynsz7lvjb4f1xk1j6ph19md46pcrg-system-units/systemd-binfmt.service.d/overrides.conf
[Unit]
X-Restart-Triggers={"aarch64-linux":{"fixBinary":false,"interpreter":"/nix/store/gaa9x4lbw7df8i7fylkhidqlfvlv4d02-qemu-aarch64-binfmt-P-x86_64-unknown-linux-musl/bin/qemu-aarch64-binfmt-P","interpreterSandboxPath":"/nix/store/gaa9x4lbw7df8i7fylkhidqlfvlv4d02-qemu-aarch64-binfmt-P-x86_64-unknown-linux-musl","magicOrExtension":"\\x7fELF\\x02\\x01\\x01\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x02\\x00\\xb7\\x00","mask":"\\xff\\xff\\xff\\xff\\xff\\xff\\xff\\x00\\xff\\xff\\xff\\xff\\xff\\xff\\x00\\xff\\xfe\\xff\\xff\\xff","matchCredentials":false,"offset":null,"openBinary":false,"preserveArgvZero":true,"recognitionType":"magic","wrapInterpreterInShell":false}}

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/x19hsscsw1rr6948336fcnpgrqdbznaw-glibc-locales-2.35-224/lib/locale/locale-archive"
Environment="PATH=/nix/store/ngw3m00r391w31n13q4m2x06amx4mqri-coreutils-9.1/bin:/nix/store/vmm828xyvm8pjwjbx33n7z9r45vv1lk3-findutils-4.9.0/bin:/nix/store/njz77ksdp38vy6wyb9bq70dzfjxm5im0-gnugrep-3.7/bin:/nix/store/scmjiz80b1hh521k06z4fgbkl6r5k84p-gnused-4.8/bin:/nix/store/sf1qmjj1im2xnmdvcpghq2h5b06z5rz2-systemd-251.7/bin:/nix/store/ngw3m00r391w31n13q4m2x06amx4mqri-coreutils-9.1/sbin:/nix/store/vmm828xyvm8pjwjbx33n7z9r45vv1lk3-findutils-4.9.0/sbin:/nix/store/njz77ksdp38vy6wyb9bq70dzfjxm5im0-gnugrep-3.7/sbin:/nix/store/scmjiz80b1hh521k06z4fgbkl6r5k84p-gnused-4.8/sbin:/nix/store/sf1qmjj1im2xnmdvcpghq2h5b06z5rz2-systemd-251.7/sbin"
Environment="TZDIR=/nix/store/p9h078icxj3axz7f6vxyb1jmi2yx94wa-tzdata-2022g/share/zoneinfo"
```

**Not working** `systemd-binfmt.service` after changing to `emulatedSystems` to `[ ]`:

```console
# /etc/systemd/system/systemd-binfmt.service
[Unit]
X-Restart-Triggers={}

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/x19hsscsw1rr6948336fcnpgrqdbznaw-glibc-locales-2.35-224/lib/locale/locale-archive"
Environment="PATH=/nix/store/ngw3m00r391w31n13q4m2x06amx4mqri-coreutils-9.1/bin:/nix/store/vmm828xyvm8pjwjbx33n7z9r45vv1lk3-findutils-4.9.0/bin:/nix/store/njz77ksdp38vy6wyb9bq70dzfjxm5im0-gnugrep-3.7/bin:/nix/store/scmjiz80b1hh521k06z4fgbkl6r5k84p-gnused-4.8/bin:/nix/store/sf1qmjj1im2xnmdvcpghq2h5b06z5rz2-systemd-251.7/bin:/nix/store/ngw3m00r391w31n13q4m2x06amx4mqri-coreutils-9.1/sbin:/nix/store/vmm828xyvm8pjwjbx33n7z9r45vv1lk3-findutils-4.9.0/sbin:/nix/store/njz77ksdp38vy6wyb9bq70dzfjxm5im0-gnugrep-3.7/sbin:/nix/store/scmjiz80b1hh521k06z4fgbkl6r5k84p-gnused-4.8/sbin:/nix/store/sf1qmjj1im2xnmdvcpghq2h5b06z5rz2-systemd-251.7/sbin"
Environment="TZDIR=/nix/store/p9h078icxj3axz7f6vxyb1jmi2yx94wa-tzdata-2022g/share/zoneinfo"
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `boot.binfmt.emulatedSystems` to have a non-empty value (I used `[ "aarch64-linux" ]`) and switch to that configuration
2. Set `boot.binfmt.emulatedSystems` back to `[ ]` and switch to that configuration
3. Try and start `systemd-binfmt` with `systemctl start systemd-binfmt`

### Expected behavior

I expect Nix to produce a valid unit file.

### Additional context

I did notice that another machine that never had `emulatedSystems` set at all has the same unit file as the "after" above. This leads me to believe it may have to do with systemd rather than the unit file itself.

### Notify maintainers
@matthewbauer or @arcnmx

### Metadata

```console
root@matrix ~# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.20230113.e285dd0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/store/rbasp0xlgysa4i8wxfj9lcdcdhldlbnn-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210783
