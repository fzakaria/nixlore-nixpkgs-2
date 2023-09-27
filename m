From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_kernel: more configs enable?
Date: Wed, 27 Sep 2023 11:34:36 +0000
Message-ID: <257638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257638
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I check the config diff of linux and linux_xanmod, I got https://github.com/NixOS/nixpkgs/pull/255683#issuecomment-1722649902

> And there are 
> ```
> # CONFIG_PREEMPT_VOLUNTARY is not set
> CONFIG_PREEMPT=y
> ``` 
> in xanmod
> 
> + `KFENCE` enable in xanmod
> 
> + File system based Direct Access (DAX) enabled in xanmod
> 
> + Pulse-Width Modulation (PWM) enabled in xanmod
> 
> + `UCLAMP_TASK` enabled in xanmod
> 
> + MTRR cleanup enabled in xanmod
> 
> + ORC unwinder enabled in xanmod
> 
> + `SCHEDSTATS` enabled in xanmod
> 
> 
> 
> + Algorithm Diffs
> 
> 	+ `lz4` for `ZSWAP_COMPRESSOR`
> 	+ `z3fold` for `ZSWAP_ZPOOL`
> 	+ `zstd` for `PSTORE_COMPRESS`

	
I noticed that some of the above configurations are enabled in the default kernel of [Arch Linux](https://gitlab.archlinux.org/archlinux/packaging/packages/linux/-/blob/6.5.5.arch1-1/config?ref_type=tags) and [Fedora](https://src.fedoraproject.org/rpms/kernel/blob/f39/f/kernel-x86_64-fedora.config), should we consider enabling some of them in NixOS to do some optimizations?
cc: @K900 @alyssais @RaitoBezarius

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257638
