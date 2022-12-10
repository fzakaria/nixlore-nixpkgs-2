From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.11.0 -> 3.11.1
Date: Sat, 10 Dec 2022 20:34:11 +0000
Message-ID: <205542.c1345379392@nixpkgs.nixlore.dev>
In-Reply-To: <205542@nixpkgs.nixlore.dev>
References: <205542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205542#issuecomment-1345379392
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR manually tested tested by:

* building by `nix-build -A geos`

* running built geosop binary
```
result/bin/geosop -a "MULTILINESTRING ((200 100, 100 100, 200 200), (200 200, 200 100), (200 200, 300 100, 200 100))" -v -e -f wkt polygonize
Input A: WKT literal
Read 1 geometries, 8 vertices  -- 62 usec
[ 1] polygonize: A[1] MultiLineString( 8 )  -> Geometry[2]  --  97 usec
POLYGON ((200 100, 100 100, 200 200, 200 100))
POLYGON ((200 100, 200 200, 300 100, 200 100))
Ran 1 polygonize ops ( 8 vertices)  -- 97 usec    (GEOS 3.11.1)
```
