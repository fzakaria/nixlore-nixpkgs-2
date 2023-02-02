From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: improve error messages for multi-title manual chapters
Date: Thu, 02 Feb 2023 22:13:12 +0000
Message-ID: <214263.rc1095142616@nixpkgs.nixlore.dev>
In-Reply-To: <214263.patch.2d69e906812f@nixpkgs.nixlore.dev>
References: <214263@nixpkgs.nixlore.dev> <214263.patch.2d69e906812f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214263#discussion_r1095142616
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -45,7 +49,13 @@ def _heading_tag(self, token: Token, tokens: Sequence[Token], i: int, options: O
>          (tag, attrs) = super()._heading_tag(token, tokens, i, options, env)
>          if self._title_seen:
>              if token.tag == 'h1':
> -                raise RuntimeError("only one title heading allowed", token)
> +                assert token.map is not None
> +                raise RuntimeError(
> +                    "only one title heading (# [text...]) allowed per manual chapter "
> +                    f"but found a second in lines [{token.map[0]}..{token.map[1]}]. "

Might be even greater to print the lines in question but it is great improvement already.
