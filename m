From: "rastertail" <rastertail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: Switch to OpenColorIO 2.x
Date: Thu, 24 Jun 2021 00:46:33 +0000
Message-ID: <127522.rc657549218@nixpkgs.nixlore.dev>
In-Reply-To: <127522.rc654893001@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev> <127522.rc654893001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522#discussion_r657549218
X-GitHub-Login: rastertail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -1,47 +1,28 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "12srvxca51czpfjl0gabpidj9n84mw78ivxy5w75qhq2mmc798sb";
> +    sha256 = "194j9jp5c8ws0fryiz936wyinphnpzwpqnzvw9ryx6rbiwrba487";
>    };
>  
> -  outputs = [ "bin" "out" "dev" ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ expat libyamlcpp ilmbase pystring lcms2 python3Packages.pybind11 ];

As there is no way to disable GPU rendering, I added the necessary dependencies for it on Linux and Darwin.
