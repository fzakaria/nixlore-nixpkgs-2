From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.apfs: drop obsolete kernel reference
Date: Tue, 13 Jun 2023 22:57:27 +0000
Message-ID: <237620.rc1228784157@nixpkgs.nixlore.dev>
In-Reply-To: <237620.patch.a80629ec9d8c@nixpkgs.nixlore.dev>
References: <237620@nixpkgs.nixlore.dev> <237620.patch.a80629ec9d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237620#discussion_r1228784157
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

Do we actually want to remove this?

- Kernel 4.4 is older than 4.9, but [is supported until 2027](https://en.wikipedia.org/wiki/Linux_kernel_version_history).
- One of the strengths of nixpkgs is being able to combine really old and new software, and if someone who happens to have to run a legacy kernel tries to install APFS with this patch they'd presumably end up with a broken build, and no good explanation why.
