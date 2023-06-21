From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Compression support missing from GDAL GeoTIFF driver
Date: Wed, 21 Jun 2023 04:51:41 +0000
Message-ID: <238882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238882
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[LERC is one of the GDAL `buildInputs`](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/development/libraries/gdal/default.nix#L124), and [GDAL is one of the QGIS `pythonBuildInputs`](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/gis/qgis/unwrapped.nix#L57), but `import osgeo.gdal; osgeo.gdal.GetDriverByName("GTiff").GetMetadata()['DMD_CREATIONOPTIONLIST']` doesn't include LERC in the `COMPRESS` option list. Am I looking at the wrong thing, or is this dependency missing in the end result?

The same seems to apply to WEBP. Related: [WEBP support build instructions for Ubuntu 22.04](https://github.com/linz/elevation/blob/13121ef45962529040cbc4fce6ecc8a2dea97fae/docs/tiff-compression/README.md#lerc-support-in-gdalqgis-on-ubuntu-linux-2204-long-term-support-lts)

Cc @palmerj @NixOS/geospatial

### Steps To Reproduce
Steps to reproduce the behavior:

1. `nix-shell -p qgis --run qgis`
2. Open the Python console (Ctrl-Alt-p)
3. Run `import osgeo.gdal; osgeo.gdal.GetDriverByName("GTiff").GetMetadata()['DMD_CREATIONOPTIONLIST']`

Alternatively, one level down:

1. `nix-build -A gdal`
2. `./result/bin/gdalinfo --format gtiff`

### Expected behavior

The strings `<Value>LERC</Value>` and `<Value>WEBP</Value>` should appear in the `COMPRESS` option names.

### Notify maintainers

@lsix @sikmir @willcohen

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.1156.ad157fe26e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238882
