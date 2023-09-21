From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.2.1 -> 9.3.0
Date: Thu, 21 Sep 2023 07:13:13 +0000
Message-ID: <256027.c1728985097@nixpkgs.nixlore.dev>
In-Reply-To: <256027@nixpkgs.nixlore.dev>
References: <256027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256027#issuecomment-1728985097
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `staging-next` #255658 this update would fix the build of `proj`, probably by this line
https://github.com/OSGeo/PROJ/blob/9.3.0/NEWS#L76

```
/build/source/test/unit/test_io.cpp:16597: Failure
Expected equality of these values:
  ellps->exportToJSON(&(JSONFormatter::create()->setSchema("foo")))
    Which is: "{\n  \"$schema\": \"foo\",\n  \"type\": \"Ellipsoid\",\n  \"name\": \"WGS 84\",\n  \"semi_major_axis\": 6378137,\n  \"inverse_flattening\": 298.257223563,\n  \"id\": {\n    \"authority\": \"EPSG\",\n    \"code\": \"abc\",\n    \"version\": 9.800000000000001,\n    \"authority_citation\": \"my citation\",\n    \"uri\": \"my uri\"\n  }\n}"
  json
    Which is: "{\n  \"$schema\": \"foo\",\n  \"type\": \"Ellipsoid\",\n  \"name\": \"WGS 84\",\n  \"semi_major_axis\": 6378137,\n  \"inverse_flattening\": 298.257223563,\n  \"id\": {\n    \"authority\": \"EPSG\",\n    \"code\": \"abc\",\n    \"version\": 9.8,\n    \"authority_citation\": \"my citation\",\n    \"uri\": \"my uri\"\n  }\n}"
With diff:
@@ -8,5 +8,5 @@
     \"authority\": \"EPSG\",
     \"code\": \"abc\",
-    \"version\": 9.800000000000001,
+    \"version\": 9.8,
     \"authority_citation\": \"my citation\",
     \"uri\": \"my uri\"
```
