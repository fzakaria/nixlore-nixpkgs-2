From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.wxPython_4_1: propagate six
Date: Sat, 10 Sep 2022 00:00:51 +0000
Message-ID: <190587.patch.c4c7f4d70061@nixpkgs.nixlore.dev>
In-Reply-To: <190587@nixpkgs.nixlore.dev>
References: <190587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190587/commits/c4c7f4d700612cdeece46869e31c9945039ba950
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[...]
  File "/nix/store/mmwa03ack302jfzhd98bqycimhji9s2m-python3.10-wxPython-4.1.1/lib/python3.10/site-packages/wx/lib/embeddedimage.py", line 18, in <module>
    from six import BytesIO
ModuleNotFoundError: No module named 'six'
```
---
 pkgs/development/python-modules/wxPython/4.1.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wxPython/4.1.nix b/pkgs/development/python-modules/wxPython/4.1.nix
index 94fb10f113b3..5d9e4ff457a1 100644
--- a/pkgs/development/python-modules/wxPython/4.1.nix
+++ b/pkgs/development/python-modules/wxPython/4.1.nix
@@ -13,6 +13,7 @@
 , wxGTK
 , pillow
 , numpy
+, six
 , libXinerama
 , libSM
 , libXxf86vm
@@ -70,7 +71,11 @@ buildPythonPackage rec {
     webkitgtk
   ];
 
-  propagatedBuildInputs = [ pillow numpy ];
+  propagatedBuildInputs = [
+    pillow
+    numpy
+    six
+  ];
 
   DOXYGEN = "${doxygen}/bin/doxygen";
 
