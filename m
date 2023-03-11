From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: add support for examples
Date: Sat, 11 Mar 2023 14:20:09 +0000
Message-ID: <220116.rc1133090325@nixpkgs.nixlore.dev>
In-Reply-To: <220116.patch.1a42c50c9627@nixpkgs.nixlore.dev>
References: <220116@nixpkgs.nixlore.dev> <220116.patch.1a42c50c9627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220116#discussion_r1133090325
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/html.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/html.py
> @@ -214,11 +214,15 @@ def ordered_list_close(self, token: Token, tokens: Sequence[Token], i: int) -> s
> [...]
>          return ""
>      def example_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
> -        if id := token.attrs.get('id'):
> -            return f'<a id="{escape(cast(str, id), True)}" />'
> -        return ""
> +        if id := cast(str, token.attrs.get('id', '')):
> +            id = f'id="{escape(id, True)}"' if id else ''
> +        return f'<a {id} />'

Why not put the id attribute to the ``? The anchor mode was previously done with `name` attribute, which is [apparently deprecated](https://developer.mozilla.org/en-US/docs/Web/HTML/Element/a#name) and the HTML spec considers `<a>` without `href` a [different use case](https://html.spec.whatwg.org/multipage/text-level-semantics.html#the-a-element:the-a-element-3) too.
