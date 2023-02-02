From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: improve error messages for multi-title manual chapters
Date: Thu, 02 Feb 2023 22:21:49 +0000
Message-ID: <214263.rc1095151141@nixpkgs.nixlore.dev>
In-Reply-To: <214263.rc1095142616@nixpkgs.nixlore.dev>
References: <214263@nixpkgs.nixlore.dev> <214263.rc1095142616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214263#discussion_r1095151141
X-GitHub-Login: pennae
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

we don't have the path of the processed chapter here and getting it would be somewhat expensive. could add a new exception type that's augmented with line info at the point where it becomes available :thinking:  not sure whether it's worth the effort though, considering that this just should not happen.

another thing we had in mind earlier was to replace the title heading as used by pandoc with yaml-like front matter. that way the error simply cannot happen any more, and front matter missing is a lot easier to diagnose as well. that'd be a really expansive change again though :/
