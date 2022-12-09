From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] or-tools: enable cross-compilation
Date: Fri, 09 Dec 2022 09:23:51 +0000
Message-ID: <205199.rc1044247729@nixpkgs.nixlore.dev>
In-Reply-To: <205199.patch.1d5e5ca56d1f@nixpkgs.nixlore.dev>
References: <205199@nixpkgs.nixlore.dev> <205199.patch.1d5e5ca56d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205199#discussion_r1044247729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -41,30 +41,38 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # or-tools normally attempts to build Protobuf for the build platform when
> +  # cross-compiling. Instead, just tell it where to find protoc.
> +  postPatch = ''
> +    echo "set(PROTOC_PRG $(type -p protoc))" > cmake/host.cmake

type -p silently fails if protoc is not available. We should either take it from PATH directly or hardcode the path here.
