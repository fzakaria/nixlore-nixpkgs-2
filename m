From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgConfigModules` testing without boilerplate
Date: Thu, 09 Feb 2023 10:53:39 +0000
Message-ID: <215162.c1423991906@nixpkgs.nixlore.dev>
In-Reply-To: <215162@nixpkgs.nixlore.dev>
References: <215162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215162#issuecomment-1423991906
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> setup hooks but at the Nix level

I can think of two forms that this could take
 - exploiting the overlay-esque nature of the `mkDerivation` argument
 - move from `mkDerivation` toward a modular derivation function
    - https://github.com/DavHau/drv-parts implements this; still backed by the Nixpkgs `mkDerivation`
    - I'd link other discussions, but I couldn't find one that specifically represents only this idea, despite it having been discussed a number of times by the Nixpkgs architecture team, fwiw

These forms aren't mutually exclusive. The prior is more easily implemented, but is not an "obviously good" direction to take; we might want to keep the number of _significantly different_ ways to declare packages to minimum; specifically <= 2; the old way and the new way.
