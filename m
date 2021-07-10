From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Sat, 10 Jul 2021 05:13:31 +0000
Message-ID: <129432.c877568932@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#issuecomment-877568932
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CitadelCore Out of curiosity, for the sdk, is there a specific reason why you install things "manually" via multiple `cp` commands as opposed to using the installer generated when invoking [`make sdk_install_pkg`](https://github.com/intel/linux-sgx/blob/ebf4534bbc8b6fc58798a566b40d0be56364f4c3/Makefile#L86-L87)
```makefile
sdk_install_pkg: sdk
	./linux/installer/bin/build-installpkg.sh sdk cve-2020-0551
```
I did this in my [PR](https://github.com/NixOS/nixpkgs/pull/126990) https://github.com/NixOS/nixpkgs/blob/f00ed27355fab3584fa5bba97cac347b0cb81fd7/pkgs/os-specific/linux/sgxsdk/default.nix#L77-L86

I am just curious. I assume you had a good reason to do so, especially given the extra tedious work required.
