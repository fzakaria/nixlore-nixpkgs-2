From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: add support for examples
Date: Sat, 11 Mar 2023 14:28:28 +0000
Message-ID: <220116.rc1133091223@nixpkgs.nixlore.dev>
In-Reply-To: <220116.rc1133088724@nixpkgs.nixlore.dev>
References: <220116@nixpkgs.nixlore.dev> <220116.rc1133088724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220116#discussion_r1133091223
X-GitHub-Login: pennae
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

once docbook compatibility is no longer needed, definitely. right now we're somewhat constrained by having to emit the same html as docbook.
