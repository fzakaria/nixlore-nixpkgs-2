From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 18:27:58 +0000
Message-ID: <212684.rc1088202576@nixpkgs.nixlore.dev>
In-Reply-To: <212684.patch.8b8670db100e@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.patch.8b8670db100e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088202576
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py
> @@ -21,14 +21,16 @@
> [...]
>              "commonmark",
>              {
>                  'maxNesting': 100,   # default is 20
>                  'html': False,       # not useful since we target many formats
>                  'typographer': True, # required for smartquotes
>              },
> -            renderer_cls=DocBookRenderer
> +            renderer_cls=lambda p: DocBookRenderer(self._manpage_urls, p)

`parser` might be cleaner name, it is what the `RendererHTML` [uses in its constructor](https://github.com/executablebooks/markdown-it-py/blob/4e8947419b87f5d80fd46367e63ed2aa03307a46/markdown_it/renderer.py#L65).

```suggestion
            renderer_cls=lambda parser: DocBookRenderer(self._manpage_urls, parser)
```
