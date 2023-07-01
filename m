From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 15:50:17 +0000
Message-ID: <239636.rc1248876454@nixpkgs.nixlore.dev>
In-Reply-To: <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248876454
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -238,25 +239,38 @@ class HTMLParameters(NamedTuple):
> [...]
> -        self._base_path, self._html_params = base_path, html_params
> +        self._in_dir, self._base_path, self._html_params = in_dir, base_path.absolute(), html_params
> +
> +    def _pull_image(self, src: str) -> str:
> +        src_path = Path(src)
> +        with open((self._in_dir / src_path), "rb") as f:
> +            content = f.read()
> +        content_hash = hashlib.sha3_256(content).hexdigest()

Maybe add a comment documenting why we are using the hash filename?
