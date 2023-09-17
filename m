From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update in 23.11 broke mono font
Date: Sun, 17 Sep 2023 17:08:13 +0000
Message-ID: <255492.c1722521327@nixpkgs.nixlore.dev>
In-Reply-To: <255492@nixpkgs.nixlore.dev>
References: <255492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255492#issuecomment-1722521327
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to find out why my test vm depends on ffmpeg. `nix why-depends` always said it doesn't, but it is the only diff.
```
> git diff aeb09d5cce028001c65e9d17789760b4a9840547 3d9d6b23f98bfe087d11c89acc95e7a2f2f4035a
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index dcb9f998e2a7..12e59c939afe 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -82,7 +82,7 @@
 , withSvtav1 ? withFullDeps && !stdenv.isAarch64 # AV1 encoder/decoder (focused on speed and correctness)
 , withTensorflow ? false # Tensorflow dnn backend support
 , withTheora ? withHeadlessDeps # Theora encoder
-, withV4l2 ? withHeadlessDeps && !stdenv.isDarwin # Video 4 Linux support
+, withV4l2 ? withFullDeps && !stdenv.isDarwin # Video 4 Linux support
 , withV4l2M2m ? withV4l2
 , withVaapi ? withHeadlessDeps && (with stdenv; isLinux || isFreeBSD) # Vaapi hardware acceleration
 , withVdpau ? withSmallDeps # Vdpau hardware acceleration
```

 @rnhmjoj do you unterstand why aeb09d5cce028001c65e9d17789760b4a9840547 messed up the font
