From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.6.1 -> 3.6.2
Date: Mon, 09 Jan 2023 19:36:28 +0000
Message-ID: <209915.c1376179119@nixpkgs.nixlore.dev>
In-Reply-To: <209915@nixpkgs.nixlore.dev>
References: <209915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209915#issuecomment-1376179119
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @dotlambda . PR diff looks good to me.

Manually tested by running following commands from built binary:

* Print GDAL version
```
./result/bin/gdalinfo --version
GDAL 3.6.2, released 2023/01/02
```

* Get list of supported raster formats
```
./result/bin/gdalinfo --formats
Supported Formats:
  VRT -raster,multidimensional raster- (rw+v): Virtual Raster
  DERIVED -raster- (ro): Derived datasets using VRT pixel functions
  GTiff -raster- (rw+vs): GeoTIFF
  COG -raster- (wv): Cloud optimized GeoTIFF generator
  NITF -raster- (rw+vs): National Imagery Transmission Format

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
{ "type": "Feature", "properties": { "Class": "Biplane", "Heading": 300, "Importance": 1.0, "Pilots": 3, "Cabin Crew": 2, "Staff": 5 }, "geometry": { "type": "Point", "coordinates": [ -93.160800552104746, 40.688405797101687 ] } },
{ "type": "Feature", "properties": { "Class": "Biplane", "Heading": 270, "Importance": 1.0, "Pilots": 3, "Cabin Crew": 4, "Staff": 7 }, "geometry": { "type": "Point", "coordinates": [ -102.436162870945353, 41.240510697032676 ] } },
{ "type": "Feature", "properties": { "Class": "Biplane", "Heading": 240, "Importance": 1.0, "Pilots": 3, "Cabin Crew": 2, "Staff": 5 }, "geometry": { "type": "Point", "coordinates": [ -112.263630089716941, 39.363354037267321 ] } },
{ "type": "Feature", "properties": { "Class": "B52", "Heading": 0, "Importance": 10.0, "Pilots": 2, "Cabin Crew": 1, "Staff": 3 }, "geometry": { "type": "Point", "coordinates": [ -103.319530710834925, 22.800207039337678 ] } },
{ "type": "Feature", "properties": { "Class": "B52", "Heading": 12, "Importance": 10.0, "Pilots": 1, "Cabin Crew": 1, "Staff": 2 }, "geometry": { "type": "Point", "coordinates": [ -102.877846790890146, 31.52346445824729 ] } },
{ "type": "Feature", "properties": { "Class": "B52", "Heading": 34, "Importance": 10.0, "Pilots": 2, "Cabin Crew": 1, "Staff": 3 }, "geometry": { "type": "Point", "coordinates": [ -99.565217391304216, 40.577984817115492 ] } },
{ "type": "Feature", "properties": { "Class": "B52", "Heading": 80, "Importance": 10.0, "Pilots": 2, "Cabin Crew": 1, "Staff": 3 }, "geometry": { "type": "Point", "coordinates": [ -94.265010351966737, 46.871980676328754 ] } },
{ "type": "Feature", "properties": { "Class": "Jet", "Heading": 160, "Importance": 4.0, "Pilots": 2, "Cabin Crew": 0, "Staff": 2 }, "geometry": { "type": "Point", "coordinates": [ -114.195997239475389, 42.399930986887753 ] } },
{ "type": "Feature", "properties": { "Class": "Jet", "Heading": 180, "Importance": 3.0, "Pilots": 1, "Cabin Crew": 0, "Staff": 1 }, "geometry": { "type": "Point", "coordinates": [ -113.257418909592715, 35.940303657695189 ] } },
{ "type": "Feature", "properties": { "Class": "Jet", "Heading": 140, "Importance": 10.0, "Pilots": 1, "Cabin Crew": 1, "Staff": 2 }, "geometry": { "type": "Point", "coordinates": [ -110.055210489992987, 31.52346445824729 ] } },
{ "type": "Feature", "properties": { "Class": "Jet", "Heading": 100, "Importance": 20.0, "Pilots": 3, "Cabin Crew": 0, "Staff": 3 }, "geometry": { "type": "Point", "coordinates": [ -104.975845410627898, 28.65251897860615 ] } }
]
}
```
