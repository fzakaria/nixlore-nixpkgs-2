From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 16 Feb 2022 21:51:52 +0000
Message-ID: <158534.rc808484347@nixpkgs.nixlore.dev>
In-Reply-To: <158534.rc808467307@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev> <158534.rc808467307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#discussion_r808484347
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

Since MoltenVK is really the only practical option on Darwin, I wasn’t sure. Of the things I’ve tested (Wine, vkQuake), they all link directly against `libMoltenVK.dylib` on Darwin instead of going through vulkan-loader (even when it’s present in the derivation’s `buildInputs`). I tried to find something that built on Darwin that would use vulkan-loader mechanism but didn’t have much luck. The other app I tried (airshipper) ended up not even using Vulkan once I fixed its `buildInputs` for Darwin.

Anyway, thanks for the feedback. I’ll push a change to make MoltenVK honor the intent of vulkan-loader and not propagate the dependency just for convenience.
