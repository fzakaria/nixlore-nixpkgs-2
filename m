From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: darwin support
Date: Mon, 09 May 2022 13:37:33 +0000
Message-ID: <171993.rc868023280@nixpkgs.nixlore.dev>
In-Reply-To: <171993.patch.14d0c3f3a17f@nixpkgs.nixlore.dev>
References: <171993@nixpkgs.nixlore.dev> <171993.patch.14d0c3f3a17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171993#discussion_r868023280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/default.nix b/pkgs/applications/audio/csound/default.nix
> @@ -26,21 +30,32 @@ stdenv.mkDerivation rec {
>    };
>  
>    cmakeFlags = [ "-DBUILD_CSOUND_AC=0" ] # fails to find Score.hpp
> -    ++ lib.optional (libjack2 != null) "-DJACK_HEADER=${libjack2}/include/jack/jack.h";
> +               ++ lib.optional stdenv.isDarwin "-DCS_FRAMEWORK_DEST=${placeholder "out"}/lib"
> +               ++ lib.optional (libjack2 != null) "-DJACK_HEADER=${libjack2}/include/jack/jack.h";

```suggestion
    ++ lib.optional stdenv.isDarwin "-DCS_FRAMEWORK_DEST=${placeholder "out"}/lib"
    ++ lib.optional (libjack2 != null) "-DJACK_HEADER=${libjack2}/include/jack/jack.h";
```
Please don't rely on overwriting packages with null which is an anti pattern.
