From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bcachefs tests
Date: Sat, 29 Jan 2022 00:32:46 +0000
Message-ID: <156071.c1024769267@nixpkgs.nixlore.dev>
In-Reply-To: <156071@nixpkgs.nixlore.dev>
References: <156071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156071#issuecomment-1024769267
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#156213 was just merged, so you can rebase on master instead of continuing to patch that in, if you like.

Yes, copying channels does take a very long time.  This test runs for 2 hours (on a 2.60GHz i5-3320M) before emitting this error message, and it happens awhile after the channel-copying step.
```
$ nix-build . -A nixosTests.installer.bcachefsSimple -I nixpkgs-overlays=/var/empty
...
machine: must succeed: nixos-install < /dev/null >&2
machine # copying channel...
machine # [  935.088741] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  937.161560] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  937.181053] systemd[1]: Finished Cleanup of Temporary Directories.
machine # building the configuration in /mnt/etc/nixos/configuration.nix...
machine # these 230 derivations will be built:
...
machine # these 361 paths will be fetched (0.00 MiB download, 1237.93 MiB unpacked):
...
machine # installing the boot loader...
machine # setting up /etc...
machine # /etc/tmpfiles.d/journal-nocow.conf:26: Failed to resolve specifier: uninitialized /etc detected, skipping
machine # All rules containing unresolvable specifiers will be skipped.
machine # updating GRUB 2 menu...
machine # installing the GRUB 2 boot loader on /dev/vda...
machine # Installing for i386-pc platform.
machine # /nix/store/k337pspx293idb80340jhkyfvxfq21q8-grub-2.06/sbin/grub-install: error: unknown filesystem.
machine # /nix/store/mdafvgivvfw45hnw3vnch0006x90aa0q-install-grub.pl: installation of GRUB on /dev/vda failed: No such file or directory
machine: output:
Test "Perform the installation" failed with error: "command `nixos-install < /dev/null >&2` failed (exit code 1)"
cleanup
kill machine (pid 8)
```
I get the same error from both of these ways of running the test:
```
nix-build nixos/tests/installer.nix -A bcachefsSimple -I nixpkgs-overlays=/var/empty
nix-build . -A nixosTests.installer.bcachefsSimple -I nixpkgs-overlays=/var/empty
```
I'm using `-I nixpkgs-overlays=/var/empty` just to make sure that none of my ~/.config/nixpkgs/overlays are affecting the way the test runs.
