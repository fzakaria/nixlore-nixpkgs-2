From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Mon, 25 Sep 2023 10:35:18 +0000
Message-ID: <206495.c1733402696@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1733402696
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @aacebedo reported it over at BambuLab https://github.com/bambulab/BambuStudio/issues/2605 and applied the patch for myself and verified this workaround is working at least to get the window open.
Thanks @zhaofengli for bumping, did the same last night and can very build working. Updated the Patch
Hope my patched git format-patch works, otherwise you'll have to copy the lines sorry.
```path
From 9b54fe3e9eba2ad4fbb9248aa4e713d50634272d Mon Sep 17 00:00:00 2001
From: Phileas Lebada <invalid.invalid>
Date: Mon, 25 Sep 2023 00:00:26 +0100
Subject: [PATCH] bambu-studio: 01.07.00.65 -> 01.07.06.92 and apply workaround
 filament segvault

---
 .../misc/bambu-studio/0002-segv-patches.patch   | 17 +++++++++++++++++
 pkgs/applications/misc/bambu-studio/default.nix |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/misc/bambu-studio/0002-segv-patches.patch

diff --git a/pkgs/applications/misc/bambu-studio/0002-segv-patches.patch b/pkgs/applications/misc/bambu-studio/0002-segv-patches.patch
new file mode 100644
index 0000000000..6aef942da3
--- /dev/null
+++ b/pkgs/applications/misc/bambu-studio/0002-segv-patches.patch
@@ -0,0 +1,17 @@
+diff -ruN ./src/slic3r/GUI/Field.cpp ../../source/src/slic3r/GUI/Field.cpp
+--- ./src/slic3r/GUI/Field.cpp	1970-01-01 01:00:01.000000000 +0100
++++ ../../source/src/slic3r/GUI/Field.cpp	2023-07-20 01:19:02.755757640 +0200
+--- Field.cpp	2023-09-24 23:56:14.054014696 +0100
++++ Field.cpp	2023-09-24 23:58:20.086430254 +0100
+@@ -1541,8 +1541,9 @@
+ 
+     wxButton* btn = dynamic_cast<wxButton*>(field->GetPickerCtrl());
+     wxImage image(btn->GetBitmap().GetSize());
+-    image.InitAlpha();
+-    memset(image.GetAlpha(), 0, image.GetWidth() * image.GetHeight());
++    // TODO: why initAlpha() raise segv?
++    /*image.InitAlpha();
++    memset(image.GetAlpha(), 0, image.GetWidth() * image.GetHeight());*/
+     wxBitmap   bmp(std::move(image));
+     wxMemoryDC dc(bmp);
+     if (!dc.IsOk()) return;
diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index 191aa4659a..94d10e8d8a 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -105,6 +105,8 @@ stdenv.mkDerivation rec {
   patches = [
     # Fix for webkitgtk linking
     ./0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
+    # Fix from orca-slicer filament profile editor segvault crash workaround
+    ./0002-segv-patches.patch
   ];
 
   doCheck = true;
-- 
2.42.0
```
