From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Tue, 18 May 2021 17:23:16 +0000
Message-ID: <108055.rc634601884@nixpkgs.nixlore.dev>
In-Reply-To: <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r634601884
X-GitHub-Login: Mindavi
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

--replace "-Werror" "" is also valid and doesn't break if the surroundings change.
