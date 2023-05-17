From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: no longer reproducible
Date: Wed, 17 May 2023 14:44:40 +0000
Message-ID: <227800.c1551535308@nixpkgs.nixlore.dev>
In-Reply-To: <227800@nixpkgs.nixlore.dev>
References: <227800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227800#issuecomment-1551535308
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed: these are two build-ids, for the 64 bit and 32 bit VDSO respectively (which are embedded as ELF files in the vmlinux rodata section).

```
[nix-shell:~/unrepro/1]$ dd if=vmlinux.rodata of=vdso.elf count=8192 skip=$((0x2fe000)) bs=1
8192+0 records in
8192+0 records out
8192 bytes (8.2 kB, 8.0 KiB) copied, 0.025571 s, 320 kB/s

[nix-shell:~/unrepro/1]$ dd if=vmlinux.2.rodata of=vdso.2.elf count=8192 skip=$((0x2fe000)) bs=1
8192+0 records in
8192+0 records out
8192 bytes (8.2 kB, 8.0 KiB) copied, 0.0262738 s, 312 kB/s

[nix-shell:~/unrepro/1]$ readelf -a vdso.elf | grep 'Build ID'
    Build ID: aac00e8b4db0964161b2570df3e83149697378d1

[nix-shell:~/unrepro/1]$ readelf -a vdso.2.elf | grep 'Build ID'
    Build ID: f5fb64ccd9c2f152048dac3561d936824771ea34
```
