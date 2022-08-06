From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vk-bootstrap: init at 0.5
Date: Sat, 06 Aug 2022 22:14:22 +0000
Message-ID: <184600.rc939580502@nixpkgs.nixlore.dev>
In-Reply-To: <184600.patch.14a7e7154b84@nixpkgs.nixlore.dev>
References: <184600@nixpkgs.nixlore.dev> <184600.patch.14a7e7154b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184600#discussion_r939580502
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vk-bootstrap/default.nix b/pkgs/development/libraries/vk-bootstrap/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  postPatch = ''
> +    # Upstream uses cmake FetchContent to resolve glfw and catch2
> +    # needed for examples and tests
> +    sed -iE 's=add_subdirectory(ext)==g' CMakeLists.txt
> +    sed -iE 's=Catch2==g' tests/CMakeLists.txt
> +  '';
> +
> +  nativeBuildInputs = [ cmake ];

I think these generally come after `src`, then the phases follow.
