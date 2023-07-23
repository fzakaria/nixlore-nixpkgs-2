From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Sun, 23 Jul 2023 21:04:25 +0000
Message-ID: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I just experienced a second boot failure due to the same issue I reported in
https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1646652958.

However, now I have more details about this failure.

Basically, the issue is that when I have the systemd in initrd option enabled, sometimes the boot process stops due to a failure to "start Switch Root":

![IMG_20230722_195541](https://github.com/NixOS/nixpkgs/assets/138138196/a7eed571-9de4-4378-8bdc-8e2a9eb3176d)

This never happens unless I enable the systemd in initrd option, and it has happened both times when the only thing I did was enable that option (nothing else changed).

There are quite a few strange things about this failure, some of which I don't know whether they are separate bugs or not:

1. The boot failure is nondeterministic. It only happens about once every 10 boots or so, without any changes whatsoever to my config (except for enabling the systemd in initrd option, as I mentioned).
2. When the failure happens, it doesn't allow me to log in, as the messages suggest I should. Instead, it says `Cannot open access to console, the root account is locked. See sulogin(8) man page for more details`. I had never experienced such issues regarding logging in as root.
3. If I press `Enter` then the boot process actually appears to proceed normally, which is not what I expected.
4. Not only does the boot proceed normally, but I don't actually experience issue #244737 anymore, which is also quite strange. However, when I don't encounter this boot failure, then `/run/wrappers` always fails to mount during boot when the systemd in initrd option is enabled.

After I fixed the issue I was having in #244892 I was able to get more log messages. Here's a new screenshot from another boot failure with more verbose logging:

![IMG_20230723_211445](https://github.com/NixOS/nixpkgs/assets/138138196/8c1230f9-f368-4d0e-96ec-107b6b5f9b12)

As you can see, it's complaining about `/sysroot` not appearing to be an OS tree, due to the `os-release` file being missing.

You may also notice that `/sysroot` was unmounted prior to the start of the `Switch Root` unit.

At first glance, you'd think this could be the cause of the problem, but when looking at the logs which I've included below, this is what actually appears to happen:

1. `/sysroot` appears to be unmounted sucessfully
2.  Then we see the 'switch root' failure
3. Almost immediately after, `/sysroot` gets mounted again.

Perhaps this suggests a race condition between mounting `/sysroot` and starting the `switch root` unit?

**NOTE: actually, this may actually not be happening "almost immediately after", please read the first comment in this issue.**

4. Again, almost immediately after, there is an attempt to unmount the `/sysroot` tree but it fails due to `/sysroot/dev` and `/sysroot/run` being busy. However, I'm not sure if this unmount attempt is simply due to the `switch root` failure or whether this is actually what is supposed to happen.

**NOTE: again, this may not be happening almost immediately after, see first comment**.

  You can click here to see all the log messages for this boot that mention `sysroot`.
**Please note that the timestamps are misleading:**

  ```
2023-07-23T20:15:03.277842+00:00 wizylap daemon.info systemd[1]: Mounting /sysroot...
2023-07-23T20:15:03.277845+00:00 wizylap daemon.info systemd[1]: Mounted /sysroot.
2023-07-23T20:15:03.277858+00:00 wizylap daemon.info systemd-sysroot-fstab-check[680]: /sysroot should be mounted in the initrd, will request daemon-reload.
2023-07-23T20:15:03.277874+00:00 wizylap daemon.info systemd-sysroot-fstab-check[680]: Requesting initrd-fs.target/start/replace...
2023-07-23T20:15:03.277879+00:00 wizylap daemon.info systemd-sysroot-fstab-check[680]: Requesting swap.target/start/replace...
2023-07-23T20:15:03.277979+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/dev/pts...
2023-07-23T20:15:03.277983+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/dev/shm...
2023-07-23T20:15:03.277987+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/nix/store...
2023-07-23T20:15:03.277991+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/proc...
2023-07-23T20:15:03.277995+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/run/keys...
2023-07-23T20:15:03.277999+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/run/wrappers...
2023-07-23T20:15:03.278003+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/sys...
2023-07-23T20:15:03.278048+00:00 wizylap daemon.info systemd[1]: sysroot-dev-pts.mount: Deactivated successfully.
2023-07-23T20:15:03.278052+00:00 wizylap daemon.info systemd[1]: Unmounted /sysroot/dev/pts.
2023-07-23T20:15:03.278055+00:00 wizylap daemon.info systemd[1]: sysroot-dev-shm.mount: Deactivated successfully.
2023-07-23T20:15:03.278060+00:00 wizylap daemon.info systemd[1]: Unmounted /sysroot/dev/shm.
2023-07-23T20:15:03.278064+00:00 wizylap daemon.info systemd[1]: sysroot-nix-store.mount: Deactivated successfully.
2023-07-23T20:15:03.278068+00:00 wizylap daemon.info systemd[1]: Unmounted /sysroot/nix/store.
2023-07-23T20:15:03.278072+00:00 wizylap daemon.info systemd[1]: sysroot-proc.mount: Deactivated successfully.
2023-07-23T20:15:03.278075+00:00 wizylap daemon.info systemd[1]: Unmounted /sysroot/proc.
2023-07-23T20:15:03.278080+00:00 wizylap daemon.info systemd[1]: sysroot-run-keys.mount: Deactivated successfully.
2023-07-23T20:15:03.278084+00:00 wizylap daemon.info systemd[1]: Unmounted /sysroot/run/keys.
2023-07-23T20:15:03.278088+00:00 wizylap daemon.info systemd[1]: sysroot-run-wrappers.mount: Deactivated successfully.
2023-07-23T20:15:03.278092+00:00 wizylap daemon.info systemd[1]: Unmounted /sysroot/run/wrappers.
2023-07-23T20:15:03.278095+00:00 wizylap daemon.info systemd[1]: sysroot-sys.mount: Deactivated successfully.
2023-07-23T20:15:03.278099+00:00 wizylap daemon.info systemd[1]: Unmounted /sysroot/sys.
2023-07-23T20:15:03.278104+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/dev...
2023-07-23T20:15:03.278107+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/run...
2023-07-23T20:15:03.278127+00:00 wizylap daemon.info systemd[1]: sysroot-dev.mount: Deactivated successfully.
2023-07-23T20:15:03.278131+00:00 wizylap daemon.info systemd[1]: Unmounted /sysroot/dev.
2023-07-23T20:15:03.278134+00:00 wizylap daemon.info systemd[1]: sysroot-run.mount: Deactivated successfully.
2023-07-23T20:15:03.278138+00:00 wizylap daemon.info systemd[1]: Unmounted /sysroot/run.
2023-07-23T20:15:03.278146+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot...
2023-07-23T20:15:03.278169+00:00 wizylap daemon.info systemd[1]: sysroot.mount: Deactivated successfully.
2023-07-23T20:15:03.278173+00:00 wizylap daemon.info systemd[1]: Unmounted /sysroot.
2023-07-23T20:15:03.278279+00:00 wizylap daemon.err @ystemctl[1226]: Failed to switch root: Specified switch root path '/sysroot' does not seem to be an OS tree. os-release file is missing.
2023-07-23T20:15:03.278410+00:00 wizylap daemon.info systemd-sysroot-fstab-check[1239]: /sysroot should be mounted in the initrd, will request daemon-reload.
2023-07-23T20:15:03.278444+00:00 wizylap daemon.info systemd-sysroot-fstab-check[1239]: Requesting initrd-fs.target/start/replace...
2023-07-23T20:15:03.278449+00:00 wizylap daemon.info systemd-sysroot-fstab-check[1239]: Requesting swap.target/start/replace...
2023-07-23T20:15:03.278666+00:00 wizylap daemon.info systemd[1]: Mounting /sysroot...
2023-07-23T20:15:03.278670+00:00 wizylap daemon.info systemd[1]: Mounted /sysroot.
2023-07-23T20:15:03.278752+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/dev...
2023-07-23T20:15:03.278755+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot/run...
2023-07-23T20:15:03.278771+00:00 wizylap daemon.info umount[1778]: umount: /sysroot/dev: target is busy.
2023-07-23T20:15:03.278787+00:00 wizylap daemon.info umount[1779]: umount: /sysroot/run: target is busy.
2023-07-23T20:15:03.278798+00:00 wizylap daemon.notice systemd[1]: sysroot-dev.mount: Mount process exited, code=exited, status=32/n/a
2023-07-23T20:15:03.278802+00:00 wizylap daemon.err systemd[1]: Failed unmounting /sysroot/dev.
2023-07-23T20:15:03.278814+00:00 wizylap daemon.notice systemd[1]: sysroot-run.mount: Mount process exited, code=exited, status=32/n/a
2023-07-23T20:15:03.278818+00:00 wizylap daemon.err systemd[1]: Failed unmounting /sysroot/run.
2023-07-23T20:15:03.278825+00:00 wizylap daemon.info systemd[1]: Unmounting /sysroot...
2023-07-23T20:15:03.278856+00:00 wizylap daemon.info umount[1780]: umount: /sysroot: target is busy.
2023-07-23T20:15:03.278865+00:00 wizylap daemon.notice systemd[1]: sysroot.mount: Mount process exited, code=exited, status=32/n/a
2023-07-23T20:15:03.278869+00:00 wizylap daemon.err systemd[1]: Failed unmounting /sysroot.
  ```
I've attached the full boot log below.

### Steps To Reproduce

All I did was enable systemd in initrd option I mentioned above.

### Expected behavior

I expected the boot process to complete without any errors or any requirement to press Enter.

I also expected to be able to login when systemd was in emergency mode, as it suggested I should.

### Screenshots

See above.

### Additional context

Here's the full boot log (well, up to a certain point), however, **please note that the timestamps are misleading**:

[log.txt](https://github.com/NixOS/nixpkgs/files/12139931/log.txt)

### Notify maintainers

cc @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245089
