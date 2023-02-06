From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ruff-lsp: init at 0.0.24
Date: Mon, 06 Feb 2023 09:41:26 +0000
Message-ID: <214720.rc1097146608@nixpkgs.nixlore.dev>
In-Reply-To: <214720.patch.86fd55beb214@nixpkgs.nixlore.dev>
References: <214720@nixpkgs.nixlore.dev> <214720.patch.86fd55beb214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214720#discussion_r1097146608
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pygls
> +    typing-extensions
> +  ];
> +
> +  postPatch = ''
> +    sed -i '/"ruff>=/d' pyproject.toml

Upstream mention `ruff` as [run-time](https://github.com/charliermarsh/ruff-lsp/blob/main/pyproject.toml#L38) dependency.
