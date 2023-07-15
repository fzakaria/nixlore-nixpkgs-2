From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: include svt-av1 in small variant
Date: Sat, 15 Jul 2023 09:23:06 +0000
Message-ID: <243551.rc1264366411@nixpkgs.nixlore.dev>
In-Reply-To: <243551.patch.9836e250547d@nixpkgs.nixlore.dev>
References: <243551@nixpkgs.nixlore.dev> <243551.patch.9836e250547d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243551#discussion_r1264366411
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -79,7 +78,7 @@
>  , withSrt ? withHeadlessDeps # Secure Reliable Transport (SRT) protocol
>  , withSsh ? withHeadlessDeps # SFTP protocol
>  , withSvg ? withFullDeps # SVG protocol
> -, withSvtav1 ? withFullDeps && !stdenv.isAarch64 # AV1 encoder/decoder (focused on speed and correctness)
> +, withSvtav1 ? withSmallDeps && !stdenv.isAarch64 # AV1 encoder/decoder (focused on speed and correctness)

```suggestion
, withSvtav1 ? withHeadlessDeps && !stdenv.isAarch64 # AV1 encoder/decoder (focused on speed and correctness)
```

Headless systems also benefit from svt-av1 support. There's nothing "headed" about it.
