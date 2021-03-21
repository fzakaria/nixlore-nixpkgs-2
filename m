From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openimageio fails to build on unstable and latest master
Date: Sun, 21 Mar 2021 15:35:42 +0000
Message-ID: <117038.c803605355@nixpkgs.nixlore.dev>
In-Reply-To: <117038@nixpkgs.nixlore.dev>
References: <117038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117038#issuecomment-803605355
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://slacky.eu/forum/viewtopic.php?t=41596
relevant thread

```patch
diff --git a/src/libOpenImageIO/exif.cpp b/src/libOpenImageIO/exif.cpp
index 10b75c21..0287d9c5 100644
--- a/src/libOpenImageIO/exif.cpp
+++ b/src/libOpenImageIO/exif.cpp
@@ -213,6 +213,9 @@ static const EXIF_tag_info exif_tag_table[] = {
 
 
 
+// libtiff > 4.1.0 defines these in tiff.h. For older libtiff, let's define
+// them ourselves.
+#ifndef GPSTAG_VERSIONID
 enum GPSTag {
     GPSTAG_VERSIONID = 0, 
     GPSTAG_LATITUDEREF = 1,  GPSTAG_LATITUDE = 2,
@@ -237,6 +240,7 @@ enum GPSTag {
     GPSTAG_DIFFERENTIAL = 30,
     GPSTAG_HPOSITIONINGERROR = 31
 };
+#endif
 
 static const EXIF_tag_info gps_tag_table[] = {
     { GPSTAG_VERSIONID,		"GPS:VersionID",	TIFF_BYTE, 4 }, 
@@ -270,7 +274,7 @@ static const EXIF_tag_info gps_tag_table[] = {
     { GPSTAG_AREAINFORMATION,	"GPS:AreaInformation",	TIFF_UNDEFINED, 1 },
     { GPSTAG_DATESTAMP,		"GPS:DateStamp",	TIFF_ASCII, 0 },
     { GPSTAG_DIFFERENTIAL,	"GPS:Differential",	TIFF_SHORT, 1 },
-    { GPSTAG_HPOSITIONINGERROR,	"GPS:HPositioningError",TIFF_RATIONAL, 1 },
+    { GPSTAG_GPSHPOSITIONINGERROR,     "GPS:HPositioningError",TIFF_RATIONAL, 1 },
     { -1, NULL }  // signal end of table
 };
 

```

This patch cherry picked from the thread above fixes openimageio 1.8. These changes are already merged upstream, so openimageio2 works if bumped to 2.2.12.0. Blender still doesn't build, need to find out why.

WIP PR:
https://github.com/NixOS/nixpkgs/pull/117128
