From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.6.0.1 -> 3.6.1
Date: Thu, 15 Dec 2022 16:39:09 +0000
Message-ID: <206272.c1353373128@nixpkgs.nixlore.dev>
In-Reply-To: <206272@nixpkgs.nixlore.dev>
References: <206272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206272#issuecomment-1353373128
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested by running following commands from built binary:

* Get list of supported raster formats
```
./result/bin/gdalinfo --formats
Supported Formats:
  VRT -raster,multidimensional raster- (rw+v): Virtual Raster
  DERIVED -raster- (ro): Derived datasets using VRT pixel functions
  GTiff -raster- (rw+vs): GeoTIFF
  COG -raster- (wv): Cloud optimized GeoTIFF generator
  NITF -raster- (rw+vs): National Imagery Transmission Format
  RPFTOC -raster- (rovs): Raster Product Format TOC format
  ECRGTOC -raster- (rovs): ECRG TOC format
  HFA -raster- (rw+v): Erdas Imagine Images (.img)
  SAR_CEOS -raster- (rov): CEOS SAR Image

...
```

* Get list of supported vector formats
```
./result/bin/ogrinfo --formats
Supported Formats:
  FITS -raster,vector- (rw+): Flexible Image Transport System
  PCIDSK -raster,vector- (rw+v): PCIDSK Database File
  netCDF -raster,multidimensional raster,vector- (rw+vs): Network Common Data Format
  PDS4 -raster,vector- (rw+vs): NASA Planetary Data System 4
  VICAR -raster,vector- (rw+v): MIPL VICAR file
  JP2OpenJPEG -raster,vector- (rwv): JPEG-2000 driver based on OpenJPEG library
  PDF -raster,vector- (rw+vs): Geospatial PDF
  MBTiles -raster,vector- (rw+v): MBTiles
  BAG -raster,multidimensional raster,vector- (rw+v): Bathymetry Attributed Grid
  EEDA -vector- (ro): Earth Engine Data API
  OGCAPI -raster,vector- (rov): OGCAPI

...
```

* Convert some QGIS test data
```
./result/bin/ogr2ogr -f GeoJSON /vsistdout/  ../../../osgeo/qgis/code/tests/testdata/points.shp
{
"type": "FeatureCollection",
"name": "points",
"crs": { "type": "name", "properties": { "name": "urn:ogc:def:crs:OGC:1.3:CRS84" } },
"features": [
{ "type": "Feature", "properties": { "Class": "Jet", "Heading": 90, "Importance": 3.0, "Pilots": 2, "Cabin Crew": 0, "Staff": 2 }, "geometry": { "type": "Point", "coordinates": [ -117.232574189095814, 37.218771566597894 ] } },
{ "type": "Feature", "properties": { "Class": "Biplane", "Heading": 0, "Importance": 1.0, "Pilots": 3, "Cabin Crew": 3, "Staff": 6 }, "geometry": { "type": "Point", "coordinates": [ -83.333333333333158, 33.888888888889113 ] } },
{ "type": "Feature", "properties": { "Class": "Jet", "Heading": 85, "Importance": 3.0, "Pilots": 1, "Cabin Crew": 1, "Staff": 2 }, "geometry": { "type": "Point", "coordinates": [ -109.613526570048194, 35.719461697722799 ] } },
{ "type": "Feature", "properties": { "Class": "Jet", "Heading": 95, "Importance": 3.0, "Pilots": 1, "Cabin Crew": 1, "Staff": 2 }, "geometry": { "type": "Point", "coordinates": [ -97.798481711525056, 34.83609385783322 ] } },
{ "type": "Feature", "properties": { "Class": "Jet", "Heading": 90, "Importance": 3.0, "Pilots": 1, "Cabin Crew": 0, "Staff": 1 }, "geometry": { "type": "Point", "coordinates": [ -88.30227743271206, 33.731884057971243 ] } },
{ "type": "Feature", "properties": { "Class": "Biplane", "Heading": 340, "Importance": 1.0, "Pilots": 3, "Cabin Crew": 3, "Staff": 6 }, "geometry": { "type": "Point", "coordinates": [ -85.652173913043328, 38.921670117322527 ] } },

...
```
