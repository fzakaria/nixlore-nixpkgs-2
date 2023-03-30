From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyproj: 3.4.1 -> 3.5.0
Date: Thu, 30 Mar 2023 06:05:49 +0000
Message-ID: <223627.c1489747444@nixpkgs.nixlore.dev>
In-Reply-To: <223627@nixpkgs.nixlore.dev>
References: <223627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223627#issuecomment-1489747444
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @dotlambda , looks OK to me.

Manually tested:

* Build
```
nix-build -A python3Packages.pyproj
```
* Test
```
nix-shell -I nixpkgs=. -p 'pkgs.python3.withPackages (p: [pkgs.python3.pkgs.pyproj])
```
```
python -c "import pyproj; print(pyproj.__version__)"
3.5.0
```
```
python -c "from pyproj import CRS; crs = CRS.from_epsg(4326); print(crs.to_epsg())"
4326
```
```
[nix-shell:~/Projects/nix/nixpkgs/code]$ python
Python 3.10.10 (main, Feb  7 2023, 12:19:31) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from pyproj import CRS
>>> crs = CRS.from_epsg(4326)
>>> crs.to_epsg()
4326
>>> crs.to_authority()
('EPSG', '4326')
>>> crs = CRS.from_proj4("+proj=omerc +lat_0=-36 +lonc=147 +alpha=-54 +k=1 +x_0=0 +y_0=0 +gamma=0 +ellps=WGS84 +towgs84=0,0,0,0,0,0,0")
>>> crs
<Bound CRS: +proj=omerc +lat_0=-36 +lonc=147 +alpha=-54 +k=1 + ...>
Name: unknown
Axis Info [cartesian]:
- E[east]: Easting (metre)
- N[north]: Northing (metre)
Area of Use:
- undefined
Coordinate Operation:
- name: Transformation from unknown to WGS84
- method: Position Vector transformation (geog2D domain)
Datum: Unknown based on WGS84 ellipsoid using towgs84=0,0,0,0,0,0,0
- Ellipsoid: WGS 84
- Prime Meridian: Greenwich
Source CRS: unknown
```
