From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: fix cross
Date: Mon, 08 Nov 2021 06:53:58 +0000
Message-ID: <144089.rc744445159@nixpkgs.nixlore.dev>
In-Reply-To: <144089.patch.8acc5fef4d18@nixpkgs.nixlore.dev>
References: <144089@nixpkgs.nixlore.dev> <144089.patch.8acc5fef4d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144089#discussion_r744445159
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0x5808d03ym23np17nl8gfbkx3c4y3d7jyyr2222wn2prswbb6x3";
>    };
>  
> -  nativeBuildInputs = [ pkg-config cmake ];
> +  nativeBuildInputs = [ buildPackages.stdenv.cc pkg-config cmake ];

Should this be in depsBuildBuild, since the target platform is also the build platform? (Does it matter?)
