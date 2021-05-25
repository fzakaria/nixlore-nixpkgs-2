From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 21:33:03 +0000
Message-ID: <124299.c848281159@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-848281159
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue of mixing proj7 and gdal (built with proj 8) encountered with mapnik _might_ affect some other packages at runtime. Searching nixpkgs as it exists in the PR:

$ git grep -l -e proj7 --and -e gdal
pkgs/applications/misc/merkaartor/default.nix
pkgs/applications/misc/qlandkartegt/default.nix
pkgs/applications/science/misc/gplates/default.nix
pkgs/servers/sql/postgresql/ext/postgis.nix

Maybe we could consider introducing an alternate version of gdal built with proj7? I don't know enough about the pros and cons of this approach to make a recommendation.

FYI, Debian has setup a tracker for their proj transition showing some dependency information. It may be of interest, especially as they make updates.
https://release.debian.org/transitions/html/auto-proj.html
