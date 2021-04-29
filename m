From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Thu, 29 Apr 2021 03:08:26 +0000
Message-ID: <106465.rc622703833@nixpkgs.nixlore.dev>
In-Reply-To: <106465.rc622443668@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.rc622443668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r622703833
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc-scripts/default.nix b/pkgs/tools/networking/vpnc-scripts/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchgit
> +, makeWrapper
> +, nettools, gawk, openresolv, coreutils, gnugrep

Oh, ugh.  I don't have a mac so didn't realize that -- sorry!

I don't see any mention of darwin/macOS on the openresolv homepage.  I think it's likely that it's not necessary, though.  The design of `vpnc-script` seems to be to test at runtime for the availability of various ways of modifying `/etc/resolv.conf`, with `openresolv` being only one of those.  I would bet that one of the other approaches will work on macOS, so it wouldn't matter if `openresolv` were unavailable when building on darwin.

The trick is how to make that happen.  I've never tried to make a nix expression's dependencies vary by platform.  Do you have any pointers on how that might be done?
