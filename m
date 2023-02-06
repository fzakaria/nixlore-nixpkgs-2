From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delayed failure with minimal config following official docs: /boot/efi: mount(2) system call failed: No space left on device
Date: Mon, 06 Feb 2023 12:24:48 +0000
Message-ID: <214871.c1418999685@nixpkgs.nixlore.dev>
In-Reply-To: <214871@nixpkgs.nixlore.dev>
References: <214871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214871#issuecomment-1418999685
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's going on with the `no space left on device` error, as I'm not familiar with that way of configuring grub, though I suspect it might have something to do with it.

To me, the more concerning issue right now would be the extreme slowdowns / freezes / timeouts / 100% CPU usage you are experiencing.

> Full DMESG for sake of complettness

Was this `dmesg` taken just before you were forced to reboot, e.g. when those processes were running at 100% cpu?

Either way, here's a few troubleshooting steps I would try:

1. Running `zpool status` when the system has already gone haywire to see if it has reported any I/O issues
2. Running `zpool set failmode=panic bpool` and `zpool set failmode=panic rpool`, so that the system is forced to crash rather than wait for the SSDs to recover in case they experience any problems. This would allows us to immediately notice any serious I/O problems. Alternatively, you can try `zpool set failmode=continue <poolname>` although there's a chance that this would not be as helpful.
4. Running `smartctl -a /dev/nvme0n1` and `smartctl -a /dev/nvme1n1` (or whatever their device names are) to see whether the Samsung SSDs are reporting any unusual values/errors. `smartctl` is a utility from the `smartmontools` package/derivation.
5. Running `smartctl -t long /dev/nvme...` on *each* SSD, to perform a long SMART self-test. Note that this may severely slow down the SSDs during the tests and they may take a long time to complete (up to hours? not sure). I think you can monitor the test progress and the test results with `smartctl -a`.
6. Running `strace -p <pid of nscd process>` when it starts using 100% CPU, to see which system calls are causing such high CPU usage.

Finally, I would also check whether the SSDs have available firmware updates, e.g. by setting `services.fwupd.enable = true;` in your config, running `nixos-rebuild switch` and then running `fwupdmgr get-updates`.

Note: Since you mentioned that you cannot complete a `nixos-rebuild switch` successfully, you might have some trouble activating the `fwupd` service I mentioned. Perhaps you can try it from a NixOS live image (I think it is possible to change the configuration of live images in case the fwupd service doesn't come enabled by default), or perhaps you can try it from another Linux distro's live image if that is easier for you.
