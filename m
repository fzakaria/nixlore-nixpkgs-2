From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica stuck on initialization
Date: Sat, 19 Feb 2022 14:15:21 +0000
Message-ID: <135068.c1046027010@nixpkgs.nixlore.dev>
In-Reply-To: <135068@nixpkgs.nixlore.dev>
References: <135068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135068#issuecomment-1046027010
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bitonic The difference between the current master and the gist is a bit large, so I incorporated the Python patchelf into the current master, see [here](https://gist.github.com/herberteuler/374899ee8bddf5a63173a1f52fcabb8c). Then I ran the two installations and measured their times.

I post two numbers for each execution, as the installation process can be broken down into two major parts: `MathInstaller` execution and patching ELF files. Because there is no timer in the build expressions themselves, I measured the second part using a timer on my phone, which is okay since it lasts at least several minutes.

The execution of the master version took 14m2.420s, with the patching taking ~5min31.71s:

```
$ time nix-env -f /home/xgp/work/nixpkgs -i mathematica
...
building '/nix/store/4vwvv7sjf3wsap1j50z8dradgq4m732a-user-environment.drv'...
created 6337 symlinks in user environment

real    14m2.420s
user    0m11.431s
sys     0m1.755s
```

The execution of the modified gist took 16m15.200s, with the patching taking ~7min32.89s:

```
$ time nix-env -f /home/xgp/work/nixpkgs-1 -i mathematica
...
building '/nix/store/ik3y9frmcdmn9nbyrs394qlw3vx8sg52-user-environment.drv'...
created 6337 symlinks in user environment

real    16m15.200s
user    0m12.301s
sys     0m2.569s
```

The Python patchelf seems to have the same effect as the Bash patchelf.

Could you verify my results?
