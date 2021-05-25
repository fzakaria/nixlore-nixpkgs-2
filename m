From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 17:43:33 +0000
Message-ID: <124299.c848082018@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-848082018
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I noticed an issue with python-mapnik. The python interpreter core dumps on exit if you "import mapnik". I believe this is due to linking with both proj 7.2.1 and proj 8.0.1. Try:

nix-shell -p python3Packages.python-mapnik --run 'python3 -c "import mapnik"'

I think there are at least two conflicts:

1. The gdal package which is required by mapnik is using proj 8.0.1, while mapnik still requires proj7.
2. The python-mapnik package references the proj package (which would be proj 8.0.1). I think that reference may be unnecessary -- or could be updated to use proj7.
