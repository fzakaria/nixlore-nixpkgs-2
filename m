From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libxfs in environment.systemPackages does not provide mkfs.xfs(1) in PATH
Date: Fri, 10 Mar 2023 10:05:35 +0000
Message-ID: <168843.c1463566940@nixpkgs.nixlore.dev>
In-Reply-To: <168843@nixpkgs.nixlore.dev>
References: <168843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168843#issuecomment-1463566940
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how `xfsprogs` and `libxfs` are defined:

```
xfsprogs = callPackage ../tools/filesystems/xfsprogs { };
libxfs = xfsprogs.dev;
```

`nix-locate` outputs:

```
libxfs.bin                                      585,104 x /nix/store/mc5napqxhwggq8vp3y2y5vimna9f7ldi-xfsprogs-6.1.1-bin/bin/mkfs.xfs
libxfs.bin                                       10,304 r /nix/store/mc5napqxhwggq8vp3y2y5vimna9f7ldi-xfsprogs-6.1.1-bin/share/man/man8/mkfs.xfs.8.gz
```

Which is technically correct: `libxfs.bin` provides `mkfs.xfs`. `nix-locate` shows `libxfs` since it is shorter than `xfsprogs.bin`. `systemPackages` should pick the `bin` output by default (I think) but perhaps this doesn't work here since `libxfs` is already the dev output?

Not sure what the best way to handle this in nix-index is. What would be a good condition so that nix-index can detect it should prefer `xfsprogs` over `libxfs` in this case?
