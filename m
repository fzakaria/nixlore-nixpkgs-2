From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quickemu - Unable to Start/Install MacOS Virtual Machine
Date: Wed, 23 Aug 2023 08:22:55 +0000
Message-ID: <250849.c1689509127@nixpkgs.nixlore.dev>
In-Reply-To: <250849@nixpkgs.nixlore.dev>
References: <250849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250849#issuecomment-1689509127
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update 2**: After a lot of git bisecting, I was able to find the cause of the issue. It is an issue with the Linux kernel. I had to downgrade the LTS kernel from 6.1.46 to 6.1.43 in order to resolve this issue.

That means there is some regression introduced in 6.1.44 that breaks MacOS virtualisation on AMD cpus...

**Solution for those interested**
```nix
  boot.kernelPackages = pkgs.linuxPackagesFor (pkgs.linux_6_1.override {
    argsOverride = rec {
      version = "6.1.43";
      modDirVersion = version;
      src = pkgs.fetchurl {
        url = "mirror://kernel/linux/kernel/v6.x/linux-${version}.tar.xz";
        sha256 = "02588pl1z8jxgxpa03rsdyg5pr0r3v0aylzp8r5ykm32193lhli4";
      };
    };
  });
```
