From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Mon, 28 Sep 2020 09:08:01 +0000
Message-ID: <98299.rc495794372@nixpkgs.nixlore.dev>
In-Reply-To: <98299.patch.cb764dbc24d5@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.patch.cb764dbc24d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495794372
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12944,7 +12944,7 @@ in
>  
>    herqq = libsForQt514.callPackage ../development/libraries/herqq { };
>  
> -  hidapi = callPackage ../development/libraries/hidapi { };
> +  hidapi = callPackage ../development/libraries/hidapi { systemd = systemdMinimal; };

I just checked the source code, and `hidapi` and `libusb1` actually depends on `udev`; not `systemd` (though of course those are one and the same package).   For documentation sake it would be nice to name the parameters `udev` instead of `systemd`; and then you don't need to repeat `systemdMinimal` all over the place but just need the toplevel `udev = systemdMinimal` alias.   Then you don't need to explicitly pass in the `systemd` parameter; as the toplevel `udev` parameter gets passed in automatically.

If that's something you're quickly willing to do; I think it would be a lot clearer for the next reader. But also feel free to ignore this as bikeshedding.  It's not a blocker by any means
