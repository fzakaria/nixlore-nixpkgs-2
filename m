From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Thu, 27 Jul 2023 09:41:29 +0000
Message-ID: <244737.c1653265538@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1653265538
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other relevant diffs in systemd generated config:

```diff
diff -r -u system-168-link/etc/systemd/system/zfs-import.target.d/overrides.conf system-169-link/etc/systemd/system/zfs-import.target.d/overrides.conf
--- system-168-link/etc/systemd/system/zfs-import.target.d/overrides.conf       1970-01-01 10:00:01.000000000 +1000
+++ system-169-link/etc/systemd/system/zfs-import.target.d/overrides.conf       1970-01-01 10:00:01.000000000 +1000
@@ -1,4 +1,2 @@
 [Unit]
-After=zfs-import-bpool.service
-Requires=zfs-import-bpool.service

Only in system-169-link/etc/systemd/system: zfs-import.target.requires

diff -r -u system-168-link/etc/systemd/system/zfs-import-bpool.service system-169-link/etc/systemd/system/zfs-import-bpool.service
--- system-168-link/etc/systemd/system/zfs-import-bpool.service 1970-01-01 10:00:01.000000000 +1000
+++ system-169-link/etc/systemd/system/zfs-import-bpool.service 1970-01-01 10:00:01.000000000 +1000
@@ -1,19 +1,19 @@
 [Unit]
 After=systemd-udev-settle.service systemd-modules-load.service systemd-ask-password-console.service
-Before=boot.mount local-fs.target
+Before=boot.mount zfs-import.target
 DefaultDependencies=no
 Description=Import ZFS pool "bpool"
 Requires=systemd-udev-settle.service
```

At this point it is probably better to go looking for the source of these changes.. some of which are clearly from #227208 and probably not the issue, and others are less clear (I will continue with this in the morning)
