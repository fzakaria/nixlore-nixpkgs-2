From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Sun, 13 Dec 2020 10:01:21 +0000
Message-ID: <102251.c743981972@nixpkgs.nixlore.dev>
In-Reply-To: <102251@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#issuecomment-743981972
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke GCC cross builds (i.e. when build != host == target) somehow, by causing cyclical references in the outputs (out <-> lib)
```
cycle detected in the references of '/nix/store/3gli04fpx2cn31h5b1sj8hk1j8f8rlbi-gcc-debug-9.3.0-powerpc64le-unknown-linux-musl' from '/nix/store/av9qib1pma6c5vdm74rind16f36xc33v-gcc-debug-9.3.0-powerpc64le-unknown-linux-musl-lib'
```
I bisected the issue with pkgsCross.powernv.gcc down to this merge, and it looks like it might have caused similar failures for other platforms' cross builds:
https://hydra.nixos.org/eval/1631713#tabs-now-fail

I'm not sure why this is happening - any ideas?
