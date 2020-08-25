From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Tue, 25 Aug 2020 19:34:55 +0000
Message-ID: <94858.c680228645@nixpkgs.nixlore.dev>
In-Reply-To: <94858@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#issuecomment-680228645
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this both stalls on my Intel Laptop, as well as AMD workstation, even after multiple tries.

On the workstation, I also saw some resets of the (virtual) ATA port in the guests' dmesg:

```machine: must succeed: su - alice -c 'VBoxManage startvm simple'
machine # [    8.192255] su[1038]: Successful su for alice by root
machine # [    8.194012] su[1038]: pam_unix(su:session): session opened for user alice by (uid=0)
machine # [    8.302174] SUPR0GipMap: fGetGipCpu=0x1b
machine # [    9.650657] vboxdrv: 0000000000000000 VMMR0.r0
machine # [    9.737208] vboxdrv: 0000000000000000 VBoxDDR0.r0
machine # [    9.710336] systemd[1]: Created slice system-vboxtestlog\x2dsimple.slice.
machine # [    9.712283] systemd[1]: Condition check resulted in FUSE Control File System being skipped.
machine # [    9.715217] systemd[1]: Condition check resulted in Kernel Configuration File System being skipped.
machine # [    9.717112] systemd[1]: Condition check resulted in File System Check on Root Device being skipped.
machine # [    9.719067] systemd[1]: Started VirtualBox Test Machine Log For simple (PID 1045/UID 1000).
machine # [    9.782617] VMMR0InitVM: eflags=246 fKernelFeatures=0x0 (SUPKERNELFEATURES_SMAP=0)
machine # [    9.752719] su[1038]: pam_unix(su:session): session closed for user alice
(1.57 seconds)
machine # [   48.240716] ata2: lost interrupt (Status 0x58)
machine # [   53.858766] ata2.00: qc timeout (cmd 0xa0)
machine # [   53.859113] ata2.00: TEST_UNIT_READY failed (err_mask=0x5)
machine # [   59.490792] ata2.00: qc timeout (cmd 0xa0)
machine # [   59.491142] ata2.00: TEST_UNIT_READY failed (err_mask=0x5)
machine # [   59.491609] ata2.00: limiting speed to MWDMA2:PIO3
machine # [   65.122815] ata2.00: qc timeout (cmd 0xa0)
machine # [   65.123185] ata2.00: TEST_UNIT_READY failed (err_mask=0x5)
machine # [   65.123643] ata2.00: disabled

```

I also tried toggling `useKvmNestedVirt` and `use64bitGuest`, but it didn't change much.
