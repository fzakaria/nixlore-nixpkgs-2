From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.apfs: drop obsolete kernel reference
Date: Wed, 14 Jun 2023 01:59:34 +0000
Message-ID: <237620.rc1228884805@nixpkgs.nixlore.dev>
In-Reply-To: <237620.rc1228784157@nixpkgs.nixlore.dev>
References: <237620@nixpkgs.nixlore.dev> <237620.rc1228784157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237620#discussion_r1228884805
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apfs/default.nix b/pkgs/os-specific/linux/apfs/default.nix
> @@ -44,7 +44,6 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/linux-apfs/linux-apfs-rw";
>      license = licenses.gpl2Only;
>      platforms = platforms.linux;
> -    broken = kernel.kernelOlder "4.9";

> > Kernel 4.4 is older than 4.9, but is supported until 2027.
> 
> There's no official upstream support anymore, though

No, there _is_ upstream support according to the linked page.

> > and if someone who happens to have to run a legacy kernel tries to install APFS
> 
> In that case you should pin nixpkgs to a revision that's known to work.

People regularly have to combine old and new software; nixpkgs is sort of famous ([Searching and installing old versions of Nix packages](https://lazamar.github.io/download-specific-package-version-with-nix/), [Building 15-year-old software with Nix](https://blinry.org/nix-time-travel/)) for supporting just this use case.

> It would be really bad if we could never clean up anything in this repository.

That's the curse of being backwards compatible. Although "never" in this case could just mean 2027.
