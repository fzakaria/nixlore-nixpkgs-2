From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.11.1 -> 3.11.2
Date: Mon, 20 Mar 2023 11:43:09 +0000
Message-ID: <222175.c1476075660@nixpkgs.nixlore.dev>
In-Reply-To: <222175@nixpkgs.nixlore.dev>
References: <222175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222175#issuecomment-1476075660
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested:

```
./result/bin/geosop -a "MULTILINESTRING ((200 100, 100 100, 200 200), (200 200, 200 100), (200 200, 300 100, 200 100))" -v -e -f wkt polygonize
Input A: WKT literal
Read 1 geometries, 8 vertices  -- 68 usec
[ 1] polygonize: A[1] MultiLineString( 8 )  -> Geometry[2]  --  71 usec
POLYGON ((200 100, 100 100, 200 200, 200 100))
POLYGON ((200 100, 200 200, 300 100, 200 100))
Ran 1 polygonize ops ( 8 vertices)  -- 71 usec    (GEOS 3.11.2)
```
