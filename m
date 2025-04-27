From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Sun, 27 Apr 2025 21:01:03 +0000
Message-ID: <119244.c2833638471@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-2833638471
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think zswap is configurable with `sysctl`. `sysctl` seems to only be for `/proc/sys` while zswap is configured through `/sys/module/zswap/parameters`

It's still doable by using[^1] systemd-tmpfiles and I'm using it for a long time without issues.
```nix
{
  systemd.tmpfiles.settings."zswap" = {
    "/sys/module/zswap/parameters/enabled"."w-".argument = "1";
    "/sys/module/zswap/parameters/zpool"."w-".argument = "zsmalloc"; # Already the default algo for new kernels.
  };
}
```

I still think we should probably enable ZSWAP by default [as Arch does](https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-2308098125), so zero configuration would be needed.

[^1]: There is an example of setting `vm.swappiness` in [tmpfiles.d(5) manpage](https://www.freedesktop.org/software/systemd/man/tmpfiles.d#id-1.7.6). So it's definitely not abusing!
