From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.4.0 -> 2.4.3
Date: Mon, 12 Dec 2022 10:33:35 +0000
Message-ID: <205757.c1346244159@nixpkgs.nixlore.dev>
In-Reply-To: <205757@nixpkgs.nixlore.dev>
References: <205757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205757#issuecomment-1346244159
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR manually tested tested:

* nix-build
```
nix-build -A pdal
/nix/store/psfjm6xzzb2b968vl3hwa379xxv3z04z-pdal-2.4.3
```
* running built binary on randomly generated data
```
./result/bin/pdal random --count 1000 --output output.txt
```
```
./result/bin/pdal info --boundary output.txt

{
  "boundary":
  {
    "area": 133.2653878,
    "avg_pt_per_sq_unit": 0.479755396,
    "avg_pt_spacing": 0.3650553215,
    "boundary": "POLYGON ((5.1676301 -7.1315494,7.4324451 4.6367747,0.638 8.5595494,-8.4212602 0.714,5.1676301 -7.1315494))",
    "boundary_json": { "type": "Polygon", "coordinates": [ [ [ 5.16763008, -7.13154944 ], [ 7.43244512, 4.63677472 ], [ 0.638, 8.55954944 ], [ -8.421260159999999, 0.714 ], [ 5.16763008, -7.13154944 ] ] ] },
    "density": 7.503823887,
    "edge_length": 0,
    "estimated_edge": 7.845549438,
    "hex_offsets": "MULTIPOINT (0 0, -2.26482 3.92277, 0 7.84555, 4.52963 7.84555, 6.79445 3.92277, 4.52963 0)",
    "sample_size": 5000,
    "threshold": 15
  },
  "file_size": 25915,
  "filename": "output.txt",
  "now": "2022-12-12T11:33:16+0100",
  "pdal_version": "2.4.3 (git-version: Release)",
  "reader": "readers.text"
}
```

* running built binary on QGIS test data
```
./result/bin/pdal info --summary ../../../osgeo/qgis/code/tests/testdata/point_clouds/las/cloud.las
{
  "file_size": 9028,
  "filename": "../../../osgeo/qgis/code/tests/testdata/point_clouds/las/cloud.las",
  "now": "2022-12-12T11:47:38+0100",
  "pdal_version": "2.4.3 (git-version: Release)",
  "reader": "readers.las",
  "summary":
  {
    "bounds":
    {
      "maxx": 498067.39,
      "maxy": 7050997.04,
      "maxz": 80.02,
      "minx": 498062,
      "miny": 7050992.84,
      "minz": 74.34
    },
    "dimensions": "X, Y, Z, Intensity, ReturnNumber, NumberOfReturns, ScanDirectionFlag, EdgeOfFlightLine, Classification, ScanAngleRank, UserData, PointSourceId, GpsTime, Red, Green, Blue",
    "num_points": 253,
    "srs":
    {
      "compoundwkt": "PROJCS[\"GDA94 / MGA zone 56\",GEOGCS[\"GDA94\",DATUM[\"Geocentric_Datum_of_Australia_1994\",SPHEROID[\"GRS 1980\",6378137,298.257222101,AUTHORITY[\"EPSG\",\"7019\"]],AUTHORITY[\"EPSG\",\"6283\"]],PRIMEM[\"Greenwich\",0,AUTHORITY[\"EPSG\",\"8901\"]],UNIT[\"degree\",0.0174532925199433,AUTHORITY[\"EPSG\",\"9122\"]],AUTHORITY[\"EPSG\",\"4283\"]],PROJECTION[\"Transverse_Mercator\"],PARAMETER[\"latitude_of_origin\",0],PARAMETER[\"central_meridian\",153],PARAMETER[\"scale_factor\",0.9996],PARAMETER[\"false_easting\",500000],PARAMETER[\"false_northing\",10000000],UNIT[\"metre\",1,AUTHORITY[\"EPSG\",\"9001\"]],AXIS[\"Easting\",EAST],AXIS[\"Northing\",NORTH],AUTHORITY[\"EPSG\",\"28356\"]]",
      "horizontal": "PROJCS[\"GDA94 / MGA zone 56\",GEOGCS[\"GDA94\",DATUM[\"Geocentric_Datum_of_Australia_1994\",SPHEROID[\"GRS 1980\",6378137,298.257222101,AUTHORITY[\"EPSG\",\"7019\"]],AUTHORITY[\"EPSG\",\"6283\"]],PRIMEM[\"Greenwich\",0,AUTHORITY[\"EPSG\",\"8901\"]],UNIT[\"degree\",0.0174532925199433,AUTHORITY[\"EPSG\",\"9122\"]],AUTHORITY[\"EPSG\",\"4283\"]],PROJECTION[\"Transverse_Mercator\"],PARAMETER[\"latitude_of_origin\",0],PARAMETER[\"central_meridian\",153],PARAMETER[\"scale_factor\",0.9996],PARAMETER[\"false_easting\",500000],PARAMETER[\"false_northing\",10000000],UNIT[\"metre\",1,AUTHORITY[\"EPSG\",\"9001\"]],AXIS[\"Easting\",EAST],AXIS[\"Northing\",NORTH],AUTHORITY[\"EPSG\",\"28356\"]]",
      "isgeocentric": false,
      "isgeographic": false,
      "prettycompoundwkt": "PROJCS[\"GDA94 / MGA zone 56\",\n    GEOGCS[\"GDA94\",\n        DATUM[\"Geocentric_Datum_of_Australia_1994\",\n            SPHEROID[\"GRS 1980\",6378137,298.257222101,\n                AUTHORITY[\"EPSG\",\"7019\"]],\n            AUTHORITY[\"EPSG\",\"6283\"]],\n        PRIMEM[\"Greenwich\",0,\n            AUTHORITY[\"EPSG\",\"8901\"]],\n        UNIT[\"degree\",0.0174532925199433,\n            AUTHORITY[\"EPSG\",\"9122\"]],\n        AUTHORITY[\"EPSG\",\"4283\"]],\n    PROJECTION[\"Transverse_Mercator\"],\n    PARAMETER[\"latitude_of_origin\",0],\n    PARAMETER[\"central_meridian\",153],\n    PARAMETER[\"scale_factor\",0.9996],\n    PARAMETER[\"false_easting\",500000],\n    PARAMETER[\"false_northing\",10000000],\n    UNIT[\"metre\",1,\n        AUTHORITY[\"EPSG\",\"9001\"]],\n    AXIS[\"Easting\",EAST],\n    AXIS[\"Northing\",NORTH],\n    AUTHORITY[\"EPSG\",\"28356\"]]",
      "prettywkt": "PROJCS[\"GDA94 / MGA zone 56\",\n    GEOGCS[\"GDA94\",\n        DATUM[\"Geocentric_Datum_of_Australia_1994\",\n            SPHEROID[\"GRS 1980\",6378137,298.257222101,\n                AUTHORITY[\"EPSG\",\"7019\"]],\n            AUTHORITY[\"EPSG\",\"6283\"]],\n        PRIMEM[\"Greenwich\",0,\n            AUTHORITY[\"EPSG\",\"8901\"]],\n        UNIT[\"degree\",0.0174532925199433,\n            AUTHORITY[\"EPSG\",\"9122\"]],\n        AUTHORITY[\"EPSG\",\"4283\"]],\n    PROJECTION[\"Transverse_Mercator\"],\n    PARAMETER[\"latitude_of_origin\",0],\n    PARAMETER[\"central_meridian\",153],\n    PARAMETER[\"scale_factor\",0.9996],\n    PARAMETER[\"false_easting\",500000],\n    PARAMETER[\"false_northing\",10000000],\n    UNIT[\"metre\",1,\n        AUTHORITY[\"EPSG\",\"9001\"]],\n    AXIS[\"Easting\",EAST],\n    AXIS[\"Northing\",NORTH],\n    AUTHORITY[\"EPSG\",\"28356\"]]",
      "proj4": "+proj=utm +zone=56 +south +ellps=GRS80 +units=m +no_defs",
      "units":
      {
        "horizontal": "metre",
        "vertical": ""
      },
      "vertical": "",
      "wkt": "PROJCS[\"GDA94 / MGA zone 56\",GEOGCS[\"GDA94\",DATUM[\"Geocentric_Datum_of_Australia_1994\",SPHEROID[\"GRS 1980\",6378137,298.257222101,AUTHORITY[\"EPSG\",\"7019\"]],AUTHORITY[\"EPSG\",\"6283\"]],PRIMEM[\"Greenwich\",0,AUTHORITY[\"EPSG\",\"8901\"]],UNIT[\"degree\",0.0174532925199433,AUTHORITY[\"EPSG\",\"9122\"]],AUTHORITY[\"EPSG\",\"4283\"]],PROJECTION[\"Transverse_Mercator\"],PARAMETER[\"latitude_of_origin\",0],PARAMETER[\"central_meridian\",153],PARAMETER[\"scale_factor\",0.9996],PARAMETER[\"false_easting\",500000],PARAMETER[\"false_northing\",10000000],UNIT[\"metre\",1,AUTHORITY[\"EPSG\",\"9001\"]],AXIS[\"Easting\",EAST],AXIS[\"Northing\",NORTH],AUTHORITY[\"EPSG\",\"28356\"]]"
    }
  }
}
```
