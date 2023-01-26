From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 19:40:52 +0000
Message-ID: <212684.rc1088267575@nixpkgs.nixlore.dev>
In-Reply-To: <212684.patch.4e2e950ab11a@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.patch.4e2e950ab11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088267575
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py
> @@ -212,6 +215,51 @@ def dd_close(self, token: Token, tokens: Sequence[Token], i: int, options: Optio
> [...]
> +        pos -= 1
> +    return found % 2 == 1
> +
> +_INLINE_ANCHOR_PATTERN = re.compile(r"\{\s*#([\w-]+)\s*\}")
> +
> +def _inline_anchor_plugin(md: markdown_it.MarkdownIt) -> None:
> +    def inline_anchor(state: markdown_it.rules_inline.StateInline, silent: bool) -> bool:
> +        if state.srcCharCode[state.pos] != 91: # [

Maybe define a constant like `LEFT_BRACKET_ASCII_CODE = ord('[')`
