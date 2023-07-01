From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 15:29:45 +0000
Message-ID: <239636.rc1248873606@nixpkgs.nixlore.dev>
In-Reply-To: <239636.rc1248859171@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.rc1248859171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248873606
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/html.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/html.py
> @@ -67,7 +67,8 @@ def link_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
>              if tokens[i + 1].type == 'link_close':
>                  tag, text = "xref", xref.title_html
>              if xref.title:
> -                title = f'title="{escape(xref.title, True)}"'
> +                # titles are already html, so we only need to make them attribute-safe
> +                title = 'title="{}"'.format(xref.title.replace('"', '&quot;'))

actually the comment is wrong here: `title_html` is html, `title` already has its tags stripped. we do still need to replace the quotes though.
