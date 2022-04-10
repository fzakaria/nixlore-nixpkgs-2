From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeAmd, microcodeIntel: fix reproducibility
Date: Sun, 10 Apr 2022 20:56:50 +0000
Message-ID: <165895.c1094367806@nixpkgs.nixlore.dev>
In-Reply-To: <165895@nixpkgs.nixlore.dev>
References: <165895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165895#issuecomment-1094367806
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the diffoscope output for microcodeAmd before and after this commit:
```
--- before/amd-ucode.img
+++ after/amd-ucode.img
├── file list
│ @@ -1 +1 @@
│ --rw-r--r--   1        0        0    47350 2022-03-19 20:39:45.000000 kernel/x86/microcode/AuthenticAMD.bin
│ +-rw-r--r--   0        0        0    47350 1970-01-01 00:00:01.000000 kernel/x86/microcode/AuthenticAMD.bin
├── kernel/x86/microcode/AuthenticAMD.bin
│ @@ -1,2960 +1,2960 @@
│ -00000000: 444d 4100 0000 0000 4000 0000 200f 6000  DMA.....@... .`.
[...]
```

And microcodeIntel:
```
--- before-2/intel-ucode.img
+++ after-2/intel-ucode.img
├── file list
│ @@ -1 +1 @@
│ --rw-r--r--   1        0        0  4669440 2022-03-19 23:09:23.000000 kernel/x86/microcode/GenuineIntel.bin
│ +-rw-r--r--   0        0        0  4669440 1970-01-01 00:00:01.000000 kernel/x86/microcode/GenuineIntel.bin
```

cc: @Artturin
