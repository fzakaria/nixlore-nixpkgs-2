From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Fri, 18 Nov 2022 13:30:48 +0000
Message-ID: <110873.rc1026439685@nixpkgs.nixlore.dev>
In-Reply-To: <110873@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r1026439685
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -97,6 +103,36 @@ let
> [...]
> +
> +        # Fix ksh paths in test suite.
> +        # patchShebangs doesn't work due to the scripts not being executable.
> +        # It doesn't seem logical to make them executable either.
> +        find -name "*.ksh" -exec sed -i 's,/bin/ksh,${ksh}/bin/ksh,' {} \;
> +
> +        # Patching maybe required for more binaries
> +        # Maybe FHS environment would be better?

Oh boy, look at the time! It's time to resurrect this PR yet again :)

I think these scripts could use [`makeWrapper`](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper) instead of awkwardly patching them. Most variables use the pattern `LOSETUP=${LOSETUP:-/sbin/losetup}`, so they can be overridden using `makeWrapper ... --set LOSETUP "${util-linux}/bin/losetup"`.

Also what's up with all the ksh stuff? I've read through `zfs-tests.sh` and to me it looks like ksh is only used on FreeBSD.
