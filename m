From: "superwhiskers" <superwhiskers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: combine `dev` and `out` outputs of expat when building
Date: Fri, 02 Jul 2021 00:26:52 +0000
Message-ID: <128808.rc662662933@nixpkgs.nixlore.dev>
In-Reply-To: <128808.rc661866762@nixpkgs.nixlore.dev>
References: <128808@nixpkgs.nixlore.dev> <128808.rc661866762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128808#discussion_r662662933
X-GitHub-Login: superwhiskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -25,8 +25,8 @@ stdenv.mkDerivation rec {
>      sha256 = "194j9jp5c8ws0fryiz936wyinphnpzwpqnzvw9ryx6rbiwrba487";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> -  buildInputs = [ expat libyamlcpp ilmbase pystring ]
> +  nativeBuildInputs = [ cmake (symlinkJoin { name = "expat"; paths = [ expat.out expat.dev ]; }) ];

paging @SuperSandro2000
