From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.apfs: drop obsolete kernel reference
Date: Wed, 14 Jun 2023 11:27:08 +0000
Message-ID: <237620.rc1229442745@nixpkgs.nixlore.dev>
In-Reply-To: <237620.rc1228784157@nixpkgs.nixlore.dev>
References: <237620@nixpkgs.nixlore.dev> <237620.rc1228784157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237620#discussion_r1229442745
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apfs/default.nix b/pkgs/os-specific/linux/apfs/default.nix
> @@ -44,7 +44,6 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/linux-apfs/linux-apfs-rw";
>      license = licenses.gpl2Only;
>      platforms = platforms.linux;
> -    broken = kernel.kernelOlder "4.9";

>  see a group called the "Civil Infrastructure Platform" is providing some limited ongoing maintenance. We have never packaged or claimed to support CIP-maintained kernels, and I don't think that organisations that need software maintained on the 25-50-year timescale they strive for are likely to find Nixpkgs (where support is guaranteed for, at most, seven months at a time) very useful.


Apart from @alyssais' remark we even drop kernels that are not supported by _upstream_ anymore (i.e. 4.4 doesn't even exist in nixpkgs anymore) @l0b0 .

> People regularly have to combine old and new software; nixpkgs is sort of famous (Searching and installing old versions of Nix packages, Building 15-year-old software with Nix) for supporting just this use case.

This is _precisely_ what I suggested, i.e. using old nixpkgs revs and ideally and/or pinning nixpkgs down to an older rev.
