From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Tue, 02 Aug 2022 14:42:24 +0000
Message-ID: <184488.rc935684648@nixpkgs.nixlore.dev>
In-Reply-To: <184488.patch.1d8269b74bf7@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev> <184488.patch.1d8269b74bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#discussion_r935684648
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    glfw3
> +    gtk3
> +    jansson
> +    libGLU
> +    mbedtls
> +    nlohmann_json
> +    yara
> +  ];

Some of them are not found by `rg -i ...` in sources such as jansson. Are they necessary? OpenGL and freetype included by cmake `find_package` are not listed here.  They may be input from other dependencies, but it is better to add it here explicitly.
