From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Sat, 07 Jan 2023 00:04:31 +0000
Message-ID: <204198.rc1063894116@nixpkgs.nixlore.dev>
In-Reply-To: <204198.r1239533863@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.r1239533863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1063894116
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -1,205 +1,486 @@
> [...]
> -      (ifMinVer "4.2" (enableFeature (reqMin "4.2") "libdav1d"))
> -    # Developer flags
> -      (enableFeature debugDeveloper "debug")
> -      (enableFeature optimizationsDeveloper "optimizations")
> -      (enableFeature extraWarningsDeveloper "extra-warnings")
> -      "--disable-stripping"
> +  configureFlags = [
> +    "--target_os=${if stdenv.hostPlatform.isMinGW then "mingw64" else stdenv.hostPlatform.parsed.kernel.name}" #mingw32 and mingw64 doesn't have a difference here, it is internally rewritten as mingw32

```suggestion
    #mingw64 is internally treated as mingw32, so 32 and 64 make no difference here
    "--target_os=${if stdenv.hostPlatform.isMinGW then "mingw64" else stdenv.hostPlatform.parsed.kernel.name}"
```
