From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 04 Aug 2022 00:19:48 +0000
Message-ID: <184395.rc937244911@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc937232592@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc937232592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r937244911
X-GitHub-Login: samuela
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

Gotcha, thanks for explaining. In that case, could we keep that comment -- or something analogous -- explaining why we need those flags passed to both steps?
