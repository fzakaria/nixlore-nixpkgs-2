From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 19:39:12 +0000
Message-ID: <212684.rc1088266194@nixpkgs.nixlore.dev>
In-Reply-To: <212684.patch.4e2e950ab11a@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.patch.4e2e950ab11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088266194
X-GitHub-Login: jtojnar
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

Maybe also underscore? https://developer.mozilla.org/en-US/docs/Web/HTML/Global_attributes/id
