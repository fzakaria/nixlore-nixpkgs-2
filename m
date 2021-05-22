From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stlink: add withGUI option
Date: Sat, 22 May 2021 14:08:25 +0000
Message-ID: <124017.rc637408368@nixpkgs.nixlore.dev>
In-Reply-To: <124017.rc637403979@nixpkgs.nixlore.dev>
References: <124017@nixpkgs.nixlore.dev> <124017.rc637403979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124017#discussion_r637408368
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -1,4 +1,13 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, libusb1
> +, gtk3
> +, pkgconfig
> +, wrapGAppsHook
> +, withGUI ? false

My reasoning for the option was the following. This package is a collection of CLI tools, one of which happens to have a rudimentary GUI. Since it's easy to do with nix, it's nice to offer the GUI as an option, but there are probably cases where you do not want to pull in GTK3, just for a microcontroller programmer.

I think enabling the option by default is reasonable since most users will already have GTK3 dependencies. Would that work @SuperSandro2000?
