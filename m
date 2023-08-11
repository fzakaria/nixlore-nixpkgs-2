From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test under clang
Date: Fri, 11 Aug 2023 20:46:10 +0000
Message-ID: <248537.rc1291761543@nixpkgs.nixlore.dev>
In-Reply-To: <248537.patch.70cea510a802@nixpkgs.nixlore.dev>
References: <248537@nixpkgs.nixlore.dev> <248537.patch.70cea510a802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248537#discussion_r1291761543
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -21,22 +21,24 @@ stdenv.mkDerivation rec {
>      "-DBUILD_SHARED_LIBS=ON"
>    ];
>  
> -  # TODO: Re-enable Darwin tests once we're on a release that has https://github.com/google/glog/issues/709#issuecomment-960381653 fixed
> -  doCheck = !stdenv.isDarwin;

Needs `doCheck = true;`. Removing this line has disabled tests on all platforms
