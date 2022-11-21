From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Mon, 21 Nov 2022 22:03:25 +0000
Message-ID: <110873.rc1028555655@nixpkgs.nixlore.dev>
In-Reply-To: <110873.rc1026439685@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev> <110873.rc1026439685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r1028555655
X-GitHub-Login: Mindavi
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

I agree! Hopefully I can find some time soon to maybe clean this up :). Of course, feel free to contribute if you feel like it.
