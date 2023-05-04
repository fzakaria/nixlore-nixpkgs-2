From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Thu, 04 May 2023 11:40:05 +0000
Message-ID: <160802.rc1184898547@nixpkgs.nixlore.dev>
In-Reply-To: <160802.patch.ca5b9dc54a99@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev> <160802.patch.ca5b9dc54a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#discussion_r1184898547
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -111,8 +117,14 @@ stdenv.mkDerivation rec {
>        sha256 = "sha256-oC+bRjEHixv1QEFO9XAm4HHOwoiT+NkhknKGPydnZ5E=";
>        revert = true;
>      })
> +    # Adds binfmt P support, activated when argv[0] ends with `-binfmt-P`.
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/qemu-team/qemu/-/raw/master/debian/patches/linux-user-binfmt-P.diff";

This does not exist anymore, removed in [this commit](https://salsa.debian.org/qemu-team/qemu/-/commit/1f805a1389b80ecda82a07b4ec190a0352fa3eb0).

I don't understand all details here, could this implementation work without the patch as well?
