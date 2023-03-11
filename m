From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: add support for examples
Date: Sat, 11 Mar 2023 14:30:32 +0000
Message-ID: <220116.rc1133091437@nixpkgs.nixlore.dev>
In-Reply-To: <220116.rc1133090325@nixpkgs.nixlore.dev>
References: <220116@nixpkgs.nixlore.dev> <220116.rc1133090325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220116#discussion_r1133091437
X-GitHub-Login: pennae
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

docbook compat ... :slightly_frowning_face: there's a lot in the generated html that could be done much better.
