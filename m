From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cross fixes
Date: Mon, 27 Mar 2023 00:44:43 +0000
Message-ID: <223142.rc1148687272@nixpkgs.nixlore.dev>
In-Reply-To: <223142.patch.e8d9eb71f67c@nixpkgs.nixlore.dev>
References: <223142@nixpkgs.nixlore.dev> <223142.patch.e8d9eb71f67c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223142#discussion_r1148687272
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmime/2.nix b/pkgs/development/libraries/gmime/2.nix
> @@ -24,6 +26,10 @@ stdenv.mkDerivation rec {
>        --replace /bin/mkdir mkdir
>    '';
>  
> +  preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    cp ${if stdenv.hostPlatform.isMusl then ./musl-iconv-detect.h else ./iconv-detect.h} ./iconv-detect.h

alternative to hardcoding `iconv-detect.h` you can invoke the emulator:
```
 "$CC" ./iconv-detect.c -o iconv-detect
 ${stdenv.hostPlatform.emulator buildPackages} ./iconv-detect
 rm iconv-detect
 ```
 
 i think this would save you from adding platform-specific (musl-specific) logic.
