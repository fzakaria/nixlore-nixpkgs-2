From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: build as shared library
Date: Wed, 25 Jan 2023 04:16:46 +0000
Message-ID: <212446.rc1086190379@nixpkgs.nixlore.dev>
In-Reply-To: <212446.patch.a72565237208@nixpkgs.nixlore.dev>
References: <212446@nixpkgs.nixlore.dev> <212446.patch.a72565237208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212446#discussion_r1086190379
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_CXX_FLAGS=-std=c++11"
>      "-DOpenMVG_BUILD_EXAMPLES=${if enableExamples then "ON" else "OFF"}"
>      "-DOpenMVG_BUILD_DOC=${if enableDocs then "ON" else "OFF"}"
> +    "-DOpenMVG_BUILD_SHARED=ON"

Should we take `stdenv.hostPlatform.isStatic` into account?
