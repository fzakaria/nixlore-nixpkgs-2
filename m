From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Wed, 19 May 2021 03:01:46 +0000
Message-ID: <108055.rc634879965@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc634601884@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc634601884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r634879965
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ gmp libidn nettle readline ];
> +
> +  postPatch = ''
> +    substituteInPlace src/CMakeLists.txt \
> +      --replace "CMAKE_STATIC_LIBRARY_SUFFIX" "CMAKE_SHARED_LIBRARY_SUFFIX" \
> +      --replace "EXTRAWARN \"-Werror -Waddress" "EXTRAWARN \"-Waddress"

I'm continuing the discussion in [this thread](https://github.com/NixOS/nixpkgs/pull/108055#discussion_r633968596)
