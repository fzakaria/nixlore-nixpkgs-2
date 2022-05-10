From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: darwin support
Date: Tue, 10 May 2022 13:45:10 +0000
Message-ID: <171993.rc869258925@nixpkgs.nixlore.dev>
In-Reply-To: <171993.rc868023280@nixpkgs.nixlore.dev>
References: <171993@nixpkgs.nixlore.dev> <171993.rc868023280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171993#discussion_r869258925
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

What is done here https://github.com/NixOS/nixpkgs/pull/171993/files#diff-4ed2a92bbf6e18ddb3330dae0f0c89e4a70c3392d5e9ae24578d4cf3475c8a9dR6-R16 is a big anti pattern
