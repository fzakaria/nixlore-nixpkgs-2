From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pystray: Add appindicator support
Date: Sun, 06 Nov 2022 09:23:05 +0000
Message-ID: <199761.c1304745416@nixpkgs.nixlore.dev>
In-Reply-To: <199761@nixpkgs.nixlore.dev>
References: <199761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199761#issuecomment-1304745416
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats because just like `jellyfin-mpv-shim` the GitHub release does not contain the shaderpack by default, the archive uploaded to [pypi](https://pypi.org/project/plex-mpv-shim/) does. 

The easieast way to fix that in `plex-mpv-shim` would be to use `fetchPypi` instead of `fetchFromGitHub`.

But then the second error `AttributeError: type object 'MpvEventID' has no attribute 'IDLE'` still causes `plex-mpv-shim` to fail on startup. See https://github.com/iwalton3/plex-mpv-shim/issues/72 for the cause and https://github.com/NixOS/nixpkgs/commit/f69011949c17784865bffc3859a3bb5efefacc24 for the commit updating `python-mpv`.

```diff
diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
index 2d0643c4ddb..4d5a9f01fac 100644
--- a/pkgs/applications/video/plex-mpv-shim/default.nix
+++ b/pkgs/applications/video/plex-mpv-shim/default.nix
@@ -1,17 +1,30 @@
-{ lib, buildPythonApplication, fetchFromGitHub, mpv, requests, python-mpv-jsonipc, pystray, tkinter }:
+{ lib, buildPythonApplication, fetchPypi, fetchFromGitHub, mpv, requests, python-mpv-jsonipc, pystray, tkinter }:
 
 buildPythonApplication rec {
   pname = "plex-mpv-shim";
   version = "1.10.3";
 
-  src = fetchFromGitHub {
-    owner = "iwalton3";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0hgv9g17dkrh3zbsx27n80yvkgix9j2x0rgg6d3qsf7hp5j3xw4r";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-GEskhfFxkj59sDt+Ut1UySbU56XNr7i9t0fEaY9/xjc=";
   };
 
-  propagatedBuildInputs = [ mpv requests python-mpv-jsonipc pystray tkinter ];
+  propagatedBuildInputs = [ 
+    # https://github.com/iwalton3/plex-mpv-shim/issues/72
+    (mpv.overrideAttrs (old: rec {
+      version = "0.5.2";
+      src = fetchFromGitHub {
+        owner = "jaseg";
+        repo = "python-mpv";
+        rev = "v${version}";
+        sha256 = "0ffskpynhl1252h6a05087lvpjgn1cn2z3caiv3i666dn1n79fjd";
+      };
+    })) 
+    requests 
+    python-mpv-jsonipc 
+    pystray 
+    tkinter
+  ];
 
   # does not contain tests
   doCheck = false;
```

Maybe there is a nicer way to do this, but this seems to work:

```
$ ./result/bin/plex-mpv-shim
2022-11-06 09:21:45,601 [    INFO] player: Using libmpv1 playback backend.
2022-11-06 09:21:45,623 [    INFO] root: Started GDM service
2022-11-06 09:21:45,624 [    INFO] client: Started HTTP server
2022-11-06 09:21:45,646 [   DEBUG] PIL.PngImagePlugin: STREAM b'IHDR' 16 13
2022-11-06 09:21:45,646 [   DEBUG] PIL.PngImagePlugin: STREAM b'zTXt' 41 1315
2022-11-06 09:21:45,646 [   DEBUG] PIL.PngImagePlugin: STREAM b'bKGD' 1368 6
2022-11-06 09:21:45,646 [   DEBUG] PIL.PngImagePlugin: b'bKGD' 1368 6 (unknown)
2022-11-06 09:21:45,647 [   DEBUG] PIL.PngImagePlugin: STREAM b'pHYs' 1386 9
2022-11-06 09:21:45,647 [   DEBUG] PIL.PngImagePlugin: STREAM b'tIME' 1407 7
2022-11-06 09:21:45,647 [   DEBUG] PIL.PngImagePlugin: b'tIME' 1407 7 (unknown)
2022-11-06 09:21:45,647 [   DEBUG] PIL.PngImagePlugin: STREAM b'IDAT' 1426 612
```

Since I've only got jellyfin, i can't test this any further here - but it's progress :)
