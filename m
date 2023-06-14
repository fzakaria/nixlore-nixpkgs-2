From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.apfs: drop obsolete kernel reference
Date: Wed, 14 Jun 2023 06:50:30 +0000
Message-ID: <237620.rc1229096866@nixpkgs.nixlore.dev>
In-Reply-To: <237620.rc1228784157@nixpkgs.nixlore.dev>
References: <237620@nixpkgs.nixlore.dev> <237620.rc1228784157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237620#discussion_r1229096866
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apfs/default.nix b/pkgs/os-specific/linux/apfs/default.nix
> @@ -44,7 +44,6 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/linux-apfs/linux-apfs-rw";
>      license = licenses.gpl2Only;
>      platforms = platforms.linux;
> -    broken = kernel.kernelOlder "4.9";

> People regularly have to combine old and new software; nixpkgs is sort of famous ([Searching and installing old versions of Nix packages](https://lazamar.github.io/download-specific-package-version-with-nix/), [Building 15-year-old software with Nix](https://blinry.org/nix-time-travel/)) for supporting just this use case.

Nixpkgs does not _support_ using out of tree packages for obsolete software.  We have never made any claim to be backwards compatible, except within a single stable release (which this change PR not target), which are each supported for seven months.  You can build old kernels with Nixpkgs (and it's cool that you can!), but we have never kept around code specifically to facilitate it, with no other use in Nixpkgs, and I don't think this is the place to start.

> Kernel 4.4 is older than 4.9, but [is supported until 2027](https://en.wikipedia.org/wiki/Linux_kernel_version_history).

This is [not correct](https://lore.kernel.org/stable/1643877137240249@kroah.com/).

Edit: I see a group called the "Civil Infrastructure Platform" is providing some limited ongoing maintenance.  We have never packaged or claimed to support CIP-maintained kernels, and I don't think that organisations that need software maintained on the 25-50-year timescale they strive for are likely to find Nixpkgs (where support is guaranteed for, at most, seven _months_ at a time) very useful.
