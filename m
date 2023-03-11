From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: add support for examples
Date: Sat, 11 Mar 2023 14:06:44 +0000
Message-ID: <220116.rc1133088724@nixpkgs.nixlore.dev>
In-Reply-To: <220116.patch.1a42c50c9627@nixpkgs.nixlore.dev>
References: <220116@nixpkgs.nixlore.dev> <220116.patch.1a42c50c9627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220116#discussion_r1133088724
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/html.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/html.py
> @@ -214,11 +214,15 @@ def ordered_list_close(self, token: Token, tokens: Sequence[Token], i: int) -> s
> [...]
> +        if id := cast(str, token.attrs.get('id', '')):
> +            id = f'id="{escape(id, True)}"' if id else ''
> +        return f'<a {id} />'
>      def example_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
> -        return ""
> +        return '<br class="example-break" />'
> +    def example_title_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
> +        return '**'

Could we use some actual heading element so that it can get picked up by assistive tech?
