From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer.luksroot test failing on master (sometimes)
Date: Sun, 31 Jan 2021 13:30:16 +0000
Message-ID: <111223.c770382935@nixpkgs.nixlore.dev>
In-Reply-To: <111223@nixpkgs.nixlore.dev>
References: <111223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111223#issuecomment-770382935
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it 3 times with the latest master and it worked every single time.

```
vm-test-run-installer-luksroot-format1> rebuild-switch: sending keys ‘supersecret
vm-test-run-installer-luksroot-format1> ‘
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey s
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey u
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey p
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey e
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey r
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey s
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey e
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey c
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey r
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey e
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey t
vm-test-run-installer-luksroot-format1> rebuild-switch: sending monitor command: sendkey ret
vm-test-run-installer-luksroot-format1> (0.01 seconds)
vm-test-run-installer-luksroot-format1> rebuild-switch: waiting for the VM to finish booting
vm-test-run-installer-luksroot-format1> rebuild-switch # [   14.648932] clocksource: Switched to clocksource acpi_pm
vm-test-run-installer-luksroot-format1> rebuild-switch # [   15.675613] EXT4-fs (dm-0): mounting ext3 file system using the ext4 subsystem
vm-test-run-installer-luksroot-format1> rebuild-switch # [   15.718121] EXT4-fs (dm-0): mounted filesystem with ordered data mode. Opts: (null)
vm-test-run-installer-luksroot-format1> rebuild-switch # [   17.330606] EXT4-fs (dm-0): re-mounted. Opts: (null)
vm-test-run-installer-luksroot-format1> rebuild-switch # [   17.337530] booting system configuration /nix/store/mljpy51bsmvpswfy2c6xcadrzzzfqd9a-nixos-system-nixos-21.03pre-git
```

One thing I noticed though is that I don't see "Passphrase for" (which the test successfully waits for) anywhere in the log. Not in failed hydra logs or successful local runs. So it looks like it's not printing everything to the build log. When I changed the passphrase so it was incorrect, the test hanged just like on Hydra. It should at least show an error message that the passphrase is incorrect. How come we're not getting the complete output log?

My best guess is that it failed to unlock the partition for some unknown reason (e.g. maybe the device is not available yet), but it's eating the error message so we have no idea why.
