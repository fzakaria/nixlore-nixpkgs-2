From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: darwin support
Date: Tue, 10 May 2022 10:33:24 +0000
Message-ID: <171993.rc869080658@nixpkgs.nixlore.dev>
In-Reply-To: <171993.rc868023280@nixpkgs.nixlore.dev>
References: <171993@nixpkgs.nixlore.dev> <171993.rc868023280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171993#discussion_r869080658
X-GitHub-Login: hlolli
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

100% valid suggestion there. But I'm not entirely sure what you mean overwriting packages with null. At least there's no null assignment?
