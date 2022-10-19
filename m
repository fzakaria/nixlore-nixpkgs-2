From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MythTV: 31.0 -> 32.0
Date: Wed, 19 Oct 2022 15:38:25 +0000
Message-ID: <190082.c1284212619@nixpkgs.nixlore.dev>
In-Reply-To: <190082@nixpkgs.nixlore.dev>
References: <190082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190082#issuecomment-1284212619
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently building MythTV 32.0 (sha256 = "0i4fs3rbk1jggh62wflpa2l03na9i1ihpz2vsdic9vfahqqjxff1") with two patches. The first is called ```disable-os-detection.patch```:

```
diff -Naur a/configure b/configure
--- a/configure	2022-04-20 16:54:16.201216465 -0400
+++ b/configure	2022-04-22 14:39:29.998895626 -0400
@@ -5894,9 +5894,9 @@
     die "ERROR: cannot find soundtouch 1.8.0 or later."
 fi
 
-if [ $target_os = "linux" ] ; then
-    . /etc/os-release
-fi
+#if [ $target_os = "linux" ] ; then
+#    . /etc/os-release
+#fi
 
 # libudfread
 if enabled system_libudfread ; then
```

The second patch is called ```fix-qmake-var-syntax.patch```.  I patched it up [upstream](https://github.com/MythTV/mythtv/issues/549), and it looks like my patch has been [merged](https://github.com/MythTV/mythtv/pull/550). Here is that patch:

```
diff -Naur b/configure c/configure
--- b/configure	2022-04-22 14:39:29.998895626 -0400
+++ c/configure	2022-04-22 14:38:36.688266601 -0400
@@ -6296,7 +6296,7 @@
 
 # add some linker flags
 check_ldflags -Wl,--warn-common
-check_ldflags '-Wl,-rpath-link,\${SRC_PATH_BARE}/external/FFmpeg/libpostproc:\${SRC_PATH_BARE}/external/FFmpeg/libswresample:\${SRC_PATH_BARE}/external/FFmpeg/libswscale:\${SRC_PATH_BARE}/external/FFmpeg/libavfilter:\${SRC_PATH_BARE}/external/FFmpeg/libavdevice:\${SRC_PATH_BARE}/external/FFmpeg/libavformat:\${SRC_PATH_BARE}/external/FFmpeg/libavcodec:\${SRC_PATH_BARE}/external/FFmpeg/libavutil:\${SRC_PATH_BARE}/external/FFmpeg/libavresample'
+check_ldflags '-Wl,-rpath-link,\$\${SRC_PATH_BARE}/external/FFmpeg/libpostproc:\$\${SRC_PATH_BARE}/external/FFmpeg/libswresample:\$\${SRC_PATH_BARE}/external/FFmpeg/libswscale:\$\${SRC_PATH_BARE}/external/FFmpeg/libavfilter:\$\${SRC_PATH_BARE}/external/FFmpeg/libavdevice:\$\${SRC_PATH_BARE}/external/FFmpeg/libavformat:\$\${SRC_PATH_BARE}/external/FFmpeg/libavcodec:\$\${SRC_PATH_BARE}/external/FFmpeg/libavutil:\$\${SRC_PATH_BARE}/external/FFmpeg/libavresample'
 enabled rpath && add_ldexeflags -Wl,-rpath,$libdir
 enabled rpath && add_ldlibflags -Wl,-rpath,$libdir
 test_ldflags -Wl,-Bsymbolic && append SHFLAGS -Wl,-Bsymbolic
```

My current ```default.nix``` derivation is like this:

```
  version = "32.0";

  src = fetchFromGitHub {
    owner = "MythTV";
    repo = "mythtv";
    rev = "v${version}";
    sha256 = "0i4fs3rbk1jggh62wflpa2l03na9i1ihpz2vsdic9vfahqqjxff1";
  };

  patches = [
    # Disables OS detection in configure script
    ./disable-os-detection.patch
    ./fix-qmake-var-syntax.patch
  ];
```

Sorry that was back in April and I didn't propagate my changes to NixOS yet!
