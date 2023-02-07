From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/manual: optionally render configuration.nix.5 directly from MD
Date: Tue, 07 Feb 2023 14:20:16 +0000
Message-ID: <214292.rc1098724427@nixpkgs.nixlore.dev>
In-Reply-To: <214292.rc1098638673@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev> <214292.rc1098638673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292#discussion_r1098724427
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
> @@ -130,7 +132,8 @@ def softbreak(self, token: Token, tokens: Sequence[Token], i: int, options: Opti
>          return " "
>      def code_inline(self, token: Token, tokens: Sequence[Token], i: int, options: OptionsDict,
>                      env: MutableMapping[str, Any]) -> str:
> -        return _protect_spaces(man_escape(token.content))
> +        s = _protect_spaces(man_escape(token.content))
> +        return f"\\fR\\(oq{s}\\(cq\\fP" if self.inline_code_is_quoted else s

added an additional comment to the variable definition to explain why the switch exists at all. this should probably cover it?
