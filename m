From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: re-enable video4linux2 support
Date: Fri, 08 Sep 2023 03:51:09 +0000
Message-ID: <253915.rc1319323972@nixpkgs.nixlore.dev>
In-Reply-To: <253915.patch.2ce1ae2cfd73@nixpkgs.nixlore.dev>
References: <253915@nixpkgs.nixlore.dev> <253915.patch.2ce1ae2cfd73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253915#discussion_r1319323972
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -82,7 +82,7 @@
>  , withSvtav1 ? withFullDeps && !stdenv.isAarch64 # AV1 encoder/decoder (focused on speed and correctness)
>  , withTensorflow ? false # Tensorflow dnn backend support
>  , withTheora ? withHeadlessDeps # Theora encoder
> -, withV4l2 ? withFullDeps && !stdenv.isDarwin # Video 4 Linux support
> +, withV4l2 ? withSmallDeps && !stdenv.isDarwin # Video 4 Linux support

Doe V4L require a headed system to be useful? If not:

```suggestion
, withV4l2 ? withHeadlessDeps && !stdenv.isDarwin # Video 4 Linux support
```
