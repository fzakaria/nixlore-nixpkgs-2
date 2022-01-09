From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg-full: better support for cross-compilation to windows, add openh264
Date: Sun, 09 Jan 2022 04:15:24 +0000
Message-ID: <153863.rc780732803@nixpkgs.nixlore.dev>
In-Reply-To: <153863.patch.d25d9f988e1e@nixpkgs.nixlore.dev>
References: <153863@nixpkgs.nixlore.dev> <153863.patch.d25d9f988e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153863#discussion_r780732803
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -259,7 +259,7 @@ stdenv.mkDerivation rec {
>  
>    configurePlatforms = [];
>    configureFlags = [
> -    "--target_os=${stdenv.hostPlatform.parsed.kernel.name}"
> +    "--target_os=${if stdenv.hostPlatform.isWindows then "mingw64" else stdenv.hostPlatform.parsed.kernel.name}" #mingw32 and mingw64 doesn't have a difference here, it is internally rewritten as mingw32

```suggestion
    "--target_os=${if stdenv.hostPlatform.isMinGW then "mingw64" else stdenv.hostPlatform.parsed.kernel.name}" #mingw32 and mingw64 doesn't have a difference here, it is internally rewritten as mingw32
```
