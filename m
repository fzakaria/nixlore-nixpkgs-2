From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Fri, 25 Sep 2020 17:45:39 +0000
Message-ID: <98299.rc495140590@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc495108855@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc495108855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495140590
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12212,7 +12212,7 @@ in
>  
>    dbxml = callPackage ../development/libraries/dbxml { };
>  
> -  dbus = callPackage ../development/libraries/dbus { };
> +  dbus = callPackage ../development/libraries/dbus { systemd = systemdMinimal; };

Also searching through the source code; only a test seems to import `dbus/dbus.h`. No other components in the systemd source code seem to use `libdbus` at all.

https://github.com/systemd/systemd/search?q=%22dbus%2Fdbus.h%22&type

So homed requiring `libdbus` seems very unlikely to me..

What makes us think we need the dbus dependency for homed? Does it not compile without it? If that's the case that's probably an upstream bug
