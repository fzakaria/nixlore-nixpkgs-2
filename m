From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vsketch: init at 1.0.0-alpha.0
Date: Sat, 06 Aug 2022 00:32:13 +0000
Message-ID: <178901.rc939456910@nixpkgs.nixlore.dev>
In-Reply-To: <178901.patch.24d624f6feb9@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev> <178901.patch.24d624f6feb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901#discussion_r939456910
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpype/default.nix b/pkgs/applications/graphics/vpype/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    matplotlib glcontext moderngl pillow pyside2
> +
> +    poetry-core
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace 'pnoise = "^0.1.0"' 'pnoise = "^0.2.0"'
> +    substituteInPlace pyproject.toml --replace 'setuptools = "^51.0.0"' 'setuptools = "^61.0.0"'

This dependency seems too constrained. Could it be loosened?
