From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix incorrect segment length in hls
Date: Mon, 05 Jul 2021 16:13:17 +0000
Message-ID: <129317.rc664034451@nixpkgs.nixlore.dev>
In-Reply-To: <129317.patch.ae8dd3c149b4@nixpkgs.nixlore.dev>
References: <129317@nixpkgs.nixlore.dev> <129317.patch.ae8dd3c149b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129317#discussion_r664034451
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/4.nix b/pkgs/development/libraries/ffmpeg/4.nix
> @@ -11,7 +12,18 @@ callPackage ./generic.nix (rec {
> [...]
>    darwinFrameworks = [ Cocoa CoreMedia VideoToolbox ];
>  
> -  /* Work around https://trac.ffmpeg.org/ticket/9242 */
> -  patches = lib.optional stdenv.isDarwin
> -    ./v2-0001-avcodec-videotoolboxenc-define-TARGET_CPU_ARM64-t.patch;
> +  patches = [
> +    # Fix incorrect segment length in HLS child playlist with fmp4 segment format
> +    # This patch included to next version

```suggestion
    # FIXME remove in version 4.5
```
