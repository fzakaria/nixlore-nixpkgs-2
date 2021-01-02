From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm-test-run-boot-bios-usb blocker
Date: Sat, 02 Jan 2021 00:57:24 +0000
Message-ID: <104642.c753411777@nixpkgs.nixlore.dev>
In-Reply-To: <104642@nixpkgs.nixlore.dev>
References: <104642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104642#issuecomment-753411777
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some differences in the log

`-`: bad log from previous comment
`+`: successful log from local build

This error seems closest to the root cause.
```diff
[messy bootloader output, redacted]
-machine # Loading /boot/initrd...CHS: Error 0c00 reading sector 81301 (40/10/32)
-machine # EDD: Error 0c00 reading sector 81301
-machine # CHS: Error 0c00 reading sector 82605 (40/31/13)
-machine # EDD: Error 0c00 reading sector 82605
-machine # ok
-machine # cProbing EDD (edd=off to disable)... ock[   ] Linux version.81 (nixbld@localhost) (gcc version.0 (GCC)) #1-NixOS SMP Wed Dec 2 07:49:57 UTC 2020
+machine # Loading /boot/initrd...ok
+machine # Probing EDD (edd=off to disable)... ok[   ] Linux version.85 (nixbld@localhost) (gcc version.0 (GCC)) #1-NixOS SMP Mon Dec 21 12:27:07 UTC 2020
 machine # [   ] Command line: [redacted]
```
A subsequent error seems to be about a fallback that doesn't work. In the successful log, no ramdisk is "detected", presumably because the virtual usb drive became the root filesystem.

probably less relevant log
```diff
-machine # [   ] RAMDISK: gzip image found at block 0
-machine # [   ] RAMDISK: incomplete write (14052 != 32768)
-machine # [   ] write error
-machine # [   ] List of all partitions:
-machine # [   ] 0100            4096 ram0
-machine # [   ]  (driver?)
-[more of the same, redacted]
-machine # [   ] No filesystem could mount root, tried:
+machine # [   ] Freeing unused kernel image memory: 1552K
+machine # [   ] Write protecting the kernel read-only data: 16384k
+machine # [   ] Freeing unused kernel image memory: 2012K
+machine # [   ] Freeing unused kernel image memory: 1924K
+machine # [   ] Run /init as init process
+machine # 
+machine # <<< NixOS Stage 1 >>>
+[test continues as normal]
```
diff command
canon(){ sed -e 's/ [0-9]*[.][0-9]*//g'; }; diff -U3 --color=always <(canon <~/Downloads/6m5q895jfljzd662wz9yiz66vsc3kxmy-vm-test-run-boot-bios-usb.drv.log) <(canon </tmp/nri21z7knvx3zkdxzip88376m178gy6m-vm-test-run-boot-bios-usb.drv.log) | less -R
