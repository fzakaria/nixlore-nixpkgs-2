From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sat, 23 Dec 2023 13:07:18 +0000
Message-ID: <224881.rc1435598142@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1435145606@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1435145606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1435598142
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  buildInputs = [ gmp libidn nettle readline ncurses ];
> +
> +  postPatch = ''
> +    # Swap the static library suffix options to shared for non-static builds
> +    ${lib.optionalString (!stdenv.hostPlatform.isStatic) ''
> +    substituteInPlace src/CMakeLists.txt \
> +      --replace "CMAKE_STATIC_LIBRARY_SUFFIX" "CMAKE_SHARED_LIBRARY_SUFFIX"
> +    ''}

Went for a list, Nix complained about concatenating strings like this.
