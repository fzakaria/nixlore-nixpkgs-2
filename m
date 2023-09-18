From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux_xanmod, linux_xanmod_latest: cleanup extra config
Date: Mon, 18 Sep 2023 01:37:35 +0000
Message-ID: <255683.c1722649902@nixpkgs.nixlore.dev>
In-Reply-To: <255683@nixpkgs.nixlore.dev>
References: <255683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255683#issuecomment-1722649902
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've compared `nix build .#linux_latest.configfile` and [xanmod's config_x86-64-v1](https://github.com/xanmod/linux/blob/6.5/CONFIGS/xanmod/gcc/config_x86-64-v1), there are some differences seems to be useful? I'm not sure if the following configurations are particularly important; if it should be configured in `linux` or `linux_xanmod`

And there are 
```
# CONFIG_PREEMPT_VOLUNTARY is not set
CONFIG_PREEMPT=y
``` 
in xanmod

+ `KFENCE` enable in xanmod

+ File system based Direct Access (DAX) enabled in xanmod

+ Pulse-Width Modulation (PWM) enabled in xanmod

+ `UCLAMP_TASK` enabled in xanmod

+ MTRR cleanup enabled in xanmod

+ ORC unwinder enabled in xanmod

+ `SCHEDSTATS` enabled in xanmod



+ Algorithm Diffs

	+ `lz4` for `ZSWAP_COMPRESSOR`
	+ `z3fold` for `ZSWAP_ZPOOL`
	+ `zstd` for `PSTORE_COMPRESS`
