From: "Jason T. Bradshaw" <jasontbradshaw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix Blu-ray ISO playback in Kodi
Date: Tue, 11 May 2021 15:34:14 +0000
Message-ID: <122597.patch.942a3cf4e404@nixpkgs.nixlore.dev>
In-Reply-To: <122597@nixpkgs.nixlore.dev>
References: <122597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122597/commits/942a3cf4e404ea2511f4428c07444bb8dba4bf6d
X-GitHub-Login: jasontbradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally, attempting to play a Blu-ray ISO resulted in errors like:

```
2021-05-10 22:04:30.045 T:875821 WARNING <general>: CreateLoader - unsupported protocol(udf) in udf://%2fkodi-test-library%2fblu-ray-test.iso/BDMV/index.bdmv
```

and a failure to play the ISO file.

This log message originates from
https://github.com/xbmc/xbmc/blob/a80d1293b0579bbed7dd7d20304ba34a20519f78/xbmc/filesystem/FileFactory.cpp#L177,
which can only be generated when the check at
https://github.com/xbmc/xbmc/blob/a80d1293b0579bbed7dd7d20304ba34a20519f78/xbmc/filesystem/FileFactory.cpp#L139-L142
doesn't exist and hence doesn't recognize the `udf://` protocol at all.

This ensures that the UDF-reading library is built and included
correctly, which allows Blu-ray ISO files to be played back successfully
once again.

I tested this on my local NixOS installation by making the change, then
running:

```
nix-shell -p kodi -I "nixpkgs=${NIXPKGS}" --command kodi
```

locally with success and seeing playback succeed for Blu-ray ISO files
using Kodi launched from within the shell.
---
 pkgs/applications/video/kodi/unwrapped.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 3e6b3dc51dc0..de6d141779d8 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -97,6 +97,13 @@ let
     sha256 = "1xxn01mhkdnp10cqdr357wx77vyzfb5glqpqyg8m0skyi75aii59";
   };
 
+  # Necessary so that Blu-ray ISO playback works as expected.
+  libudfread = builtins.fetchTarball {
+    name = "libudfread";
+    url = "https://mirrors.kodi.tv/build-deps/sources/libudfread-1.1.0.tar.gz";
+    sha256 = "1ijlg9lsic5f2nrsqxlwqprhrdcqk0n1abfvsxgm6hyrzfni91zj";
+  };
+
   kodi_platforms = lib.optional gbmSupport "gbm"
     ++ lib.optional waylandSupport "wayland"
     ++ lib.optional x11Support "x11";
@@ -177,6 +184,8 @@ in stdenv.mkDerivation {
       "-Dlibdvdcss_URL=${libdvdcss}"
       "-Dlibdvdnav_URL=${libdvdnav}"
       "-Dlibdvdread_URL=${libdvdread}"
+      "-DENABLE_INTERNAL_UDFREAD=ON"
+      "-DUDFREAD_URL=${libudfread}"
       "-DGIT_VERSION=${kodiReleaseDate}"
       "-DENABLE_EVENTCLIENTS=ON"
       "-DENABLE_INTERNAL_CROSSGUID=OFF"
