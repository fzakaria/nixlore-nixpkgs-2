From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 01 Dec 2022 04:59:40 +0000
Message-ID: <166858.r1200361915@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#pullrequestreview-1200361915
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've been unable to get this PR working with lxd 5.8:
```
─❯ lxc launch images:alpine/3.17 t1 --vm -c security.secureboot=false
Error: Failed parsing vsock address: input does not match format
```
This section of code was modified https://github.com/lxc/lxd/pull/11080 which was in the 5.8 release. I spent some time troubleshooting this but need to dig deeper.

I tried rolling the PR back to lxd 5.7. Which allows me to create a VM, but they crash on start. This was also run with `images:alpine/3.17`.
```
KVM internal error. Suberror: 1
extra data[0]: 0x0000000000000000
extra data[1]: 0x0000000000000400
extra data[2]: 0x0000000100000014
extra data[3]: 0x00000000000a0000
extra data[4]: 0x0000000000000000
extra data[5]: 0x0000000000000000
emulation failure
EAX=0000ef11 EBX=00000272 ECX=00000271 EDX=00000103
ESI=00000000 EDI=00000271 EBP=0000000c ESP=0000aa8c
EIP=0008b000 EFL=00003002 [-------] CPL=0 II=0 A20=1 SMM=0 HLT=0
ES =6fe8 0006fe80 ffffffff 00809300
CS =1500 00015000 ffffffff 00809b00
SS =5000 00050000 ffffffff 00809300
DS =0000 00000000 ffffffff 00809300
FS =0000 00000000 ffffffff 00809300
GS =0000 00000000 ffffffff 00809300
LDT=0000 00000000 0000ffff 00008200
TR =0000 00000000 0000ffff 00008b00
GDT=     000f6720 00000037
IDT=     00000000 000003ff
CR0=00010032 CR2=00000000 CR3=3fc01000 CR4=00000648
DR0=0000000000000000 DR1=0000000000000000 DR2=0000000000000000 DR3=0000000000000000 
DR6=00000000ffff0ff0 DR7=0000000000000400
EFER=0000000000000800
Code=00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 <00> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
```
