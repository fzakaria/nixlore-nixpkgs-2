From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 04 Aug 2022 00:17:35 +0000
Message-ID: <184395.rc937244074@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc937232592@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc937232592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r937244074
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -199,26 +203,24 @@ let
>        "zlib"
>      ];
>  
> -    # Make sure Bazel knows about our configuration flags during fetching so that the
> -    # relevant dependencies can be downloaded.
> -    bazelFetchFlags = bazel-build.bazelBuildFlags;
> -
> -    bazelBuildFlags = [

`bazelFlags` are inherited by both the build (https://github.com/NixOS/nixpkgs/blob/7b5ac19d7b5f6e029001b101cab7b73b7a45ed71/pkgs/build-support/build-bazel-package/default.nix#L55) and the fetch (https://github.com/NixOS/nixpkgs/blob/7b5ac19d7b5f6e029001b101cab7b73b7a45ed71/pkgs/build-support/build-bazel-package/default.nix#L59) derivations.
