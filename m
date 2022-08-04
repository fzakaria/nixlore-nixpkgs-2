From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Thu, 04 Aug 2022 11:20:02 +0000
Message-ID: <185124.rc937663779@nixpkgs.nixlore.dev>
In-Reply-To: <185124.patch.bf3489173acb@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev> <185124.patch.bf3489173acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#discussion_r937663779
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -164,10 +166,12 @@ stdenv.mkDerivation rec {
>      "-DARROW_BUILD_STATIC=${if enableShared then "OFF" else "ON"}"
>      "-DARROW_BUILD_TESTS=ON"
>      "-DARROW_BUILD_INTEGRATION=ON"
> +    "-DTHRIFT_INCLUDE_DIR=${thrift}/include"

This was necessary to prevent automatic discovery of `THRIFT_INCLUDE_DIR` as `${thrift}/include/thrift`. I'm not sure how this ever worked given that the invocation of `find_path` didn't change between 8.0.0 and 9.0.0.
