From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.5.4 -> 2.5.5
Date: Mon, 19 Jun 2023 14:04:15 +0000
Message-ID: <238358.c1597251711@nixpkgs.nixlore.dev>
In-Reply-To: <238358@nixpkgs.nixlore.dev>
References: <238358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238358#issuecomment-1597251711
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR manually tested tested:

* nix-build
```
nix-build -A pdal
```

* run built binary on randomly generated data
```
./result/bin/pdal random --count 1000 --output output.txt
```

```
./result/bin/pdal info --boundary output.txt

{
  "boundary":
  {
    "area": 130.2626026,
    "avg_pt_per_sq_unit": 0.4689453697,
    "avg_pt_spacing": 0.3609191082,
    "boundary": "POLYGON ((5.1883077 -7.3976564,7.4274615 4.2373282,0.71 8.1156564,-8.2466154 0.359,5.1883077 -7.3976564))",
    "boundary_json": { "type": "Polygon", "coordinates": [ [ [ 5.18830768, -7.39765643 ], [ 7.42746152, 4.23732821 ], [ 0.71, 8.11565643 ], [ -8.246615350000001, 0.359 ], [ 5.18830768, -7.39765643 ] ] ] },
    "density": 7.676800399,
    "edge_length": 0,
    "estimated_edge": 7.75665643,
    "hex_offsets": "MULTIPOINT (0 0, -2.23915 3.87833, 0 7.75666, 4.47831 7.75666, 6.71746 3.87833, 4.47831 0)",
    "sample_size": 5000,
    "threshold": 15
  },
  "file_size": 25915,
  "filename": "output.txt",
  "now": "2023-06-19T16:02:41+0200",
  "pdal_version": "2.5.5 (git-version: Release)",
  "reader": "readers.text"
}
```

* run built binary on QGIS test data
```
./result/bin/pdal info --summary ../../../osgeo/qgis/code/tests/testdata/point_clouds/las/cloud.las
{
  "file_size": 9028,
  "filename": "../../../osgeo/qgis/code/tests/testdata/point_clouds/las/cloud.las",
  "now": "2023-06-19T16:03:35+0200",
  "pdal_version": "2.5.5 (git-version: Release)",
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

...
```
