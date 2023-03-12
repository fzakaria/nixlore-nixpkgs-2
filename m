From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrangel: fix darwin build
Date: Sun, 12 Mar 2023 21:42:34 +0000
Message-ID: <220893.rc1133327443@nixpkgs.nixlore.dev>
In-Reply-To: <220893.rc1133325827@nixpkgs.nixlore.dev>
References: <220893@nixpkgs.nixlore.dev> <220893.rc1133325827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220893#discussion_r1133327443
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -95,7 +96,7 @@ mkDerivation rec {
>      "-DDAB_LIB=${dab_lib}"
>      "-DLIBSERIALDV_INCLUDE_DIR:PATH=${serialdv}/include/serialdv"
>      "-DLIMESUITE_INCLUDE_DIR:PATH=${limesuite}/include"
> -    "-DLIMESUITE_LIBRARY:FILEPATH=${limesuite}/lib/libLimeSuite.so"
> +    ("-DLIMESUITE_LIBRARY:FILEPATH=${limesuite}/lib/libLimeSuite." + (if stdenv.isDarwin then "dylib" else "so"))

That's where the helper was! Fixed!
