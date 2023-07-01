From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 15:45:06 +0000
Message-ID: <239636.rc1248875885@nixpkgs.nixlore.dev>
In-Reply-To: <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248875885
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -238,25 +239,38 @@ class HTMLParameters(NamedTuple):
> [...]
>  
>      def __init__(self, toplevel_tag: str, revision: str, html_params: HTMLParameters,
>                   manpage_urls: Mapping[str, str], xref_targets: dict[str, XrefTarget],
> -                 base_path: Path):
> +                 in_dir: Path, base_path: Path):
>          super().__init__(toplevel_tag, revision, manpage_urls, xref_targets)
> -        self._base_path, self._html_params = base_path, html_params
> +        self._in_dir, self._base_path, self._html_params = in_dir, base_path.absolute(), html_params

Do we need to save lines like this? It is obscures diffs and the non-locality makes the assignments harder to reason about.
