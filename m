From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: add targetPrefix to hardcoded references to CC=cc
Date: Wed, 17 Feb 2021 00:12:29 +0000
Message-ID: <113295.rc577228019@nixpkgs.nixlore.dev>
In-Reply-To: <113295.patch.223f25cf4a2c@nixpkgs.nixlore.dev>
References: <113295@nixpkgs.nixlore.dev> <113295.patch.223f25cf4a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113295#discussion_r577228019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/junixsocket/default.nix b/pkgs/development/libraries/java/junixsocket/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>    ANT_ARGS =
>      # Note that our OpenJDK on Darwin is currently 32-bit, so we have to build a 32-bit dylib.
>      (if stdenv.is64bit then [ "-Dskip32=true" ] else [ "-Dskip64=true" ])
> -    ++ [ "-Dgcc=cc" "-Dant.build.javac.source=1.6" ]
> +    ++ [ "-Dgcc=${stdenv.cc.targetPrefix}cc" "-Dant.build.javac.source=1.6" ]

Not sure about this one.
