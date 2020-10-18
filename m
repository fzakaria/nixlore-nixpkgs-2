From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spooles: fix build on darwin
Date: Sun, 18 Oct 2020 20:22:50 +0000
Message-ID: <101031.rc507208874@nixpkgs.nixlore.dev>
In-Reply-To: <101031.rc507208646@nixpkgs.nixlore.dev>
References: <101031@nixpkgs.nixlore.dev> <101031.rc507208646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101031#discussion_r507208874
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/spooles/default.nix b/pkgs/development/libraries/science/math/spooles/default.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
>      ./spooles.patch
>    ];
>  
> +  postPatch = stdenv.lib.optionalString stdenv.cc.isClang ''

Oh! I believe you are correct. Should this be hostPlatform.isDarwin then?
