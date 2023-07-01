From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 16:04:39 +0000
Message-ID: <239636.rc1248885030@nixpkgs.nixlore.dev>
In-Reply-To: <239636.rc1248882609@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.rc1248882609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248885030
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -478,8 +492,10 @@ def _included_thing(self, tag: str, token: Token, tokens: Sequence[Token], i: in
>              # we do not set _hlevel_offset=0 because docbook doesn't either.
>          else:
>              inner = outer
> +        in_dir = self._in_dir
>          for included, path in fragments:
>              try:
> +                self._in_dir = (in_dir / path).parent

Ah, you are right. Sorry.
