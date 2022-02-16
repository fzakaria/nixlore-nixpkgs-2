From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 16 Feb 2022 23:22:31 +0000
Message-ID: <158534.rc808537503@nixpkgs.nixlore.dev>
In-Reply-To: <158534.rc808467307@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev> <158534.rc808467307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#discussion_r808537503
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -14,7 +14,9 @@ stdenv.mkDerivation rec {
>      });
>  
>    nativeBuildInputs = [ cmake pkg-config ];
> -  buildInputs = [ libX11 libxcb libXrandr vulkan-headers wayland ];
> +  buildInputs = [ vulkan-headers ]
> +    ++ lib.optionals (!stdenv.isDarwin) [ libX11 libxcb libXrandr wayland ];
> +  propagatedBuildInputs = lib.optional stdenv.isDarwin darwin.moltenvk;

> Of the things I’ve tested (Wine, vkQuake), they all link directly against libMoltenVK.dylib on Darwin instead of going through vulkan-loader

Should those be depending on vulkan-loader at all, then? Sounds like a direct moltenvk dependency is called for in those cases. vulkan-loader is useful on macos--it allows the validation layers to be used, for example--but if software doesn't use it, it doesn't seem terribly sensible to pretend otherwise.
