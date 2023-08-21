From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid module needs ashmem
Date: Mon, 21 Aug 2023 03:06:26 +0000
Message-ID: <250302.c1685555032@nixpkgs.nixlore.dev>
In-Reply-To: <250302@nixpkgs.nixlore.dev>
References: <250302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250302#issuecomment-1685555032
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ASHMEM` is set only when the kernel version is between 5.0 and 5.18 as defined in [Nixpkgs here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix#L1025). My non-Asahi stock NixOS system is 6.1.43 and my Asahi NixOS system is 6.3.0. I doubt this is an Asahi NixOS specific problem and might more be of Nixpkgs isn't picking up the kernel config right.

Plus I did set other kernel config like `ANDROID_BINDER_IPC` to `y` (as mentioned earlier) which the error mentions needing to be set. Despite it being set, it still throws the error saying that option isn't set but it is. So just "enabling ashmem" would not work, especially since `ASHMEM` was removed from the kernel in 5.18 which is in that version's changelog.
