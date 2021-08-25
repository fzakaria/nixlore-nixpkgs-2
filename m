From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: drop writeC
Date: Wed, 25 Aug 2021 07:36:39 +0000
Message-ID: <135642.rc695480077@nixpkgs.nixlore.dev>
In-Reply-To: <135642.patch.982f46985e37@nixpkgs.nixlore.dev>
References: <135642@nixpkgs.nixlore.dev> <135642.patch.982f46985e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135642#discussion_r695480077
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -99,51 +99,6 @@ rec {
> [...]
> -        export PKG_CONFIG_PATH=${concatMapStringsSep ":" (pkg: "${pkg}/lib/pkgconfig") libraries}
> -        gcc \
> -            ${optionalString (libraries != [])
> -              "$(pkg-config --cflags --libs ${
> -                concatMapStringsSep " " (pkg: "$(find ${escapeShellArg pkg}/lib/pkgconfig -name \\*.pc)") libraries
> -              })"
> -            } \
> -            -O \

This should have been -O2?
