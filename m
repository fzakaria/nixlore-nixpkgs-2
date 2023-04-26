From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: add linux_{zen,lxq} to top-level
Date: Wed, 26 Apr 2023 15:38:30 +0000
Message-ID: <228164.c1523634088@nixpkgs.nixlore.dev>
In-Reply-To: <228164@nixpkgs.nixlore.dev>
References: <228164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228164#issuecomment-1523634088
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have much context but yeah I think the idea was to move to `linuxPackages` / `linuxKernel.packages`.



```
> rg "linuxPackages.*\.kernel" pkgs/top-level/
pkgs/top-level/all-packages.nix
26724:    base = linuxPackages.kernel;
26737:  linux = linuxPackages.kernel;
26740:  linux_latest = linuxPackages_latest.kernel;
26752:  linux-rt = linuxPackages-rt.kernel;
26753:  linux-rt_latest = linuxPackages-rt_latest.kernel;
26757:  linux_hardened = linuxPackages_hardened.kernel;
26759:  linux_4_14_hardened = linuxPackages_4_14_hardened.kernel;
26761:  linux_4_19_hardened = linuxPackages_4_19_hardened.kernel;
26773:  linux_hardkernel_latest = linuxPackages_hardkernel_latest.kernel;
26777:  linux-libre = linuxPackages-libre.kernel;
26779:  linux_latest-libre = linuxPackages_latest-libre.kernel;
```

Recent kernels are missing and I think *_latest should be removed if that is the direction nixpkgs is going.
