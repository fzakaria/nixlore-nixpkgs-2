From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 19:41:35 +0000
Message-ID: <212684.rc1088268187@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1088266194@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1088266194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088268187
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py
> @@ -212,6 +215,51 @@ def dd_close(self, token: Token, tokens: Sequence[Token], i: int, options: Optio
> [...]
> +def _is_escaped(srcCharCode: tuple[int, ...], pos: int) -> bool:
> +    found = 0
> +    while pos >= 0 and srcCharCode[pos] == 92: # ord('\\')
> +        found += 1
> +        pos -= 1
> +    return found % 2 == 1
> +
> +_INLINE_ANCHOR_PATTERN = re.compile(r"\{\s*#([\w-]+)\s*\}")

that's [included](https://docs.python.org/3/library/re.html#index-34) in `\w`:
> Matches Unicode word characters; this includes alphanumeric characters (as defined by [str.isalnum()](https://docs.python.org/3/library/stdtypes.html#str.isalnum)) as well as the underscore (_).
