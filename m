From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Thu, 13 Oct 2022 03:07:51 +0000
Message-ID: <195371.rc994067964@nixpkgs.nixlore.dev>
In-Reply-To: <195371.patch.4984ee8bbbc8@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.patch.4984ee8bbbc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r994067964
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -203,6 +203,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
>  
>    qtforkawesome = callPackage ../development/libraries/qtforkawesome { };
>  
> +  qtgreet = callPackage ../os-specific/linux/qtgreet/default.nix { };

Why should this be put as os-specific?

`os-specific` is mostly for low-level, "unportable" and highly specific things strongly tied to a certain environment. Things like alsamixer, systemd, kernel modules, Apple SDK...

The things you are trying to package here are highly dependent on ... wayland.

And, well, someone can argue that Wayland runs only on Linux, but this is mostly by lack of manpower. There is nothing inherently OS specific on Wayland and its apps/APIs.

Indeed there is some incipient support going on NetBSD: https://blog.netbsd.org/tnf/entry/wayland_on_netbsd_trials_and
