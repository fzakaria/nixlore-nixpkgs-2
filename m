From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[staging]_ffmpeg:_ffmpeg=5F4_=E2=86=92_ffmpeg?= =?utf-8?q?=5F5?=
Date: Wed, 01 Mar 2023 16:17:07 +0000
Message-ID: <218309.c1450423904@nixpkgs.nixlore.dev>
In-Reply-To: <218309@nixpkgs.nixlore.dev>
References: <218309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218309#issuecomment-1450423904
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of cleanup, [ffmpeg 6 is out](https://git.ffmpeg.org/gitweb/ffmpeg.git/blob/refs/heads/release/6.0:/RELEASE_NOTES).

I tried to package it with:

```diff
diff --git c/pkgs/development/libraries/ffmpeg/6.nix i/pkgs/development/libraries/ffmpeg/6.nix
new file mode 100644
index 00000000000..37bdf5b060f
--- /dev/null
+++ i/pkgs/development/libraries/ffmpeg/6.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "6.0";
+  sha256 = "sha256-RVbgsafIbeUUNXmUbDQ03ZN42oaUo0njqROo7KOQgv0=";
+}
diff --git c/pkgs/top-level/all-packages.nix i/pkgs/top-level/all-packages.nix
index 1ddec927d95..fedc4500268 100644
--- c/pkgs/top-level/all-packages.nix
+++ i/pkgs/top-level/all-packages.nix
@@ -19762,6 +19762,18 @@ with pkgs;
     ffmpegVariant = "full";
   };
 
+  ffmpeg_6 = callPackage ../development/libraries/ffmpeg/6.nix {
+    inherit (darwin.apple_sdk.frameworks)
+      Cocoa CoreServices CoreAudio CoreMedia AVFoundation MediaToolbox
+      VideoDecodeAcceleration VideoToolbox;
+  };
+  ffmpeg_6-headless = ffmpeg_6.override {
+    ffmpegVariant = "headless";
+  };
+  ffmpeg_6-full = ffmpeg_6.override {
+    ffmpegVariant = "full";
+  };
+
   # Aliases
   # Please make sure this is updated to the latest version on the next major
   # update to ffmpeg
```

But it fails to detect the `cuvid` dependency:

```
ERROR: cuvid requested, but not all dependencies are satisfied: ffnvcodec
```

Although according to [this upstream commit](https://git.ffmpeg.org/gitweb/ffmpeg.git/commitdiff/85051febc62e396cbe46c55d674fa809c890d3f9?hp=c775410f318353941dc980b78f2ed4807ee66046) and the fact we add `nv-codec-headers-9.1.23.1` as a dependency, it should be working..
