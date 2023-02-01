From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fiona: 1.8.22 -> 1.9.0
Date: Wed, 01 Feb 2023 11:58:41 +0000
Message-ID: <213956.c1411939445@nixpkgs.nixlore.dev>
In-Reply-To: <213956@nixpkgs.nixlore.dev>
References: <213956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213956#issuecomment-1411939445
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested by:

* `nix-build -A python3Packages.fiona`
* Printing Fiona version and the list of supported drivers
```
nix-shell -I nixpkgs=. -p 'pkgs.python3.withPackages (p: [pkgs.python3.pkgs.fiona])'

python -c "import fiona; fiona.show_versions(); print(fiona.supported_drivers)"
Fiona version: 1.9.0
GDAL version: 3.6.2
PROJ version: 9.1.1

OS: Linux 5.15.90
Python: 3.10.9
Python executable: '/nix/store/0ns497f9fgz4l7r0nb4d354rpaiphz6j-python3-3.10.9-env/bin/python3.10'

{'DXF': 'rw', 'CSV': 'raw', 'OpenFileGDB': 'raw', 'ESRIJSON': 'r', 'ESRI Shapefile': 'raw', 'FlatGeobuf': 'raw', 'GeoJSON': 'raw', 'GeoJSONSeq': 'raw', 'GPKG': 'raw', 'GML': 'rw', 'OGR_GMT': 'rw', 'GPX': 'rw', 'Idrisi': 'r', 'MapInfo File': 'raw', 'DGN': 'raw', 'PCIDSK': 'raw', 'OGR_PDS': 'r', 'S57': 'r', 'SQLite': 'raw', 'TopoJSON': 'r'}
```
