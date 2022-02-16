From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 16 Feb 2022 22:50:39 +0000
Message-ID: <158534.rc808520322@nixpkgs.nixlore.dev>
In-Reply-To: <158534.rc808467307@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev> <158534.rc808467307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#discussion_r808520322
X-GitHub-Login: reckenrode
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

I ended up punting on multiple ICDs. I assume doing so would require coordination with nix-darwin to establish a place for ICD-type stuff (presumably following NixOS’s lead), but Darwin Nix users won’t necessarily be using nix-darwin. It just seems like a lot of additional complexity for a very niche use case (and llvmpipe doesn’t even support aarch64 currently).
