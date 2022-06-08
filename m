From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] updated color patch
Date: Wed, 08 Jun 2022 17:12:01 +0000
Message-ID: <176930.patch.f50d327f00f0@nixpkgs.nixlore.dev>
In-Reply-To: <176930@nixpkgs.nixlore.dev>
References: <176930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176930/commits/f50d327f00f00147c4fb9abb083baf311273d3ac
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drivers/foo2zjs/dell1250c-color-fix.patch | 34 ++++++++++++++-----
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/pkgs/misc/drivers/foo2zjs/dell1250c-color-fix.patch b/pkgs/misc/drivers/foo2zjs/dell1250c-color-fix.patch
index 74a03b8abed6..ba0bea32b7ca 100644
--- a/pkgs/misc/drivers/foo2zjs/dell1250c-color-fix.patch
+++ b/pkgs/misc/drivers/foo2zjs/dell1250c-color-fix.patch
@@ -1,13 +1,29 @@
 diff --git a/PPD/Dell-1250c.ppd b/PPD/Dell-1250c.ppd
-index 828ecd6..7e78ce4 100644
+index 828ecd6..20f3595 100644
 --- a/PPD/Dell-1250c.ppd
 +++ b/PPD/Dell-1250c.ppd
-@@ -95,7 +95,7 @@
- *OpenUI *ColorMode/Color Mode: PickOne
- *FoomaticRIPOption ColorMode: enum CmdLine A
- *OrderDependency: 120 AnySetup *ColorMode
+@@ -92,15 +92,15 @@
+ *FoomaticRIPOptionSetting Quality=normal: "  "
+ *CloseUI: *Quality
+ 
+-*OpenUI *ColorMode/Color Mode: PickOne
+-*FoomaticRIPOption ColorMode: enum CmdLine A
+-*OrderDependency: 120 AnySetup *ColorMode
 -*DefaultColorMode: Monochrome
-+*DefaultColorMode: Color
- *ColorMode Color/Color: "%% FoomaticRIPOptionSetting: ColorMode=Color"
- *FoomaticRIPOptionSetting ColorMode=Color: "-c "
- *ColorMode Monochrome/Monochrome: "%% FoomaticRIPOptionSetting: ColorMode=Monochrome"
+-*ColorMode Color/Color: "%% FoomaticRIPOptionSetting: ColorMode=Color"
+-*FoomaticRIPOptionSetting ColorMode=Color: "-c "
+-*ColorMode Monochrome/Monochrome: "%% FoomaticRIPOptionSetting: ColorMode=Monochrome"
+-*FoomaticRIPOptionSetting ColorMode=Monochrome: " "
+-*CloseUI: *ColorMode
++*OpenUI *ColorModel/Color Mode: PickOne
++*FoomaticRIPOption ColorModel: enum CmdLine A
++*OrderDependency: 120 AnySetup *ColorModel
++*DefaultColorModel: Color
++*ColorModel RGB/Color: "%% FoomaticRIPOptionSetting: ColorModel=Color"
++*FoomaticRIPOptionSetting ColorModel=RGB: "-c "
++*ColorModel Gray/Monochrome: "%% FoomaticRIPOptionSetting: ColorMode=Monochrome"
++*FoomaticRIPOptionSetting ColorModel=Gray: " "
++*CloseUI: *ColorModel
+ 
+ *OpenUI *PageSize/Page Size: PickOne
+ *FoomaticRIPOption PageSize: enum CmdLine A
