From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_6: init at 6.0
Date: Wed, 22 Mar 2023 16:51:09 +0000
Message-ID: <222549.rc1145136565@nixpkgs.nixlore.dev>
In-Reply-To: <222549.patch.c6c2c7a293cb@nixpkgs.nixlore.dev>
References: <222549@nixpkgs.nixlore.dev> <222549.patch.c6c2c7a293cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222549#discussion_r1145136565
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19890,6 +19890,18 @@ with pkgs;
>      ffmpegVariant = "full";
>    };
>  
> +  ffmpeg_6 = callPackage ../development/libraries/ffmpeg/6.nix {
> +     inherit (darwin.apple_sdk.frameworks)
> +      Cocoa CoreServices CoreAudio CoreMedia AVFoundation MediaToolbox
> +      VideoDecodeAcceleration VideoToolbox;

I think it'd be cleaner and more expressive if `generic.nix` wouldn't change, and instead here you'd use:

```suggestion
      VideoDecodeAcceleration VideoToolbox;
    nv-codec-headers = nv-codec-headers-11;
```
