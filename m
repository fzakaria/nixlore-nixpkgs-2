From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.apfs: drop obsolete kernel reference
Date: Tue, 13 Jun 2023 23:22:53 +0000
Message-ID: <237620.rc1228798786@nixpkgs.nixlore.dev>
In-Reply-To: <237620.rc1228784157@nixpkgs.nixlore.dev>
References: <237620@nixpkgs.nixlore.dev> <237620.rc1228784157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237620#discussion_r1228798786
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

> Kernel 4.4 is older than 4.9, but is supported until 2027.

There's no official upstream support anymore, though and we don't even have it packaged in here anymore.

> and if someone who happens to have to run a legacy kernel tries to install APFS

In that case you should pin nixpkgs to a revision that's known to work. It would be really bad if we could never clean up anything in this repository.
