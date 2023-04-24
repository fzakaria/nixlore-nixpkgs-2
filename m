From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ruff-lsp: init at 0.0.24
Date: Mon, 24 Apr 2023 12:35:52 +0000
Message-ID: <214720.rc1175220385@nixpkgs.nixlore.dev>
In-Reply-To: <214720.patch.86fd55beb214@nixpkgs.nixlore.dev>
References: <214720@nixpkgs.nixlore.dev> <214720.patch.86fd55beb214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214720#discussion_r1175220385
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    lsprotocol
> +    typing-extensions
> +  ];
> +
> +  postPatch = ''
> +    # ruff binary added to PATH in wrapper so it's not needed
> +    sed -i '/"ruff>=/d' pyproject.toml
> +  '';

This should be right under `src`.
