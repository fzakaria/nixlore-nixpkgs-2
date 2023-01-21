From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Sat, 21 Jan 2023 21:53:57 +0000
Message-ID: <211598.rc1083339823@nixpkgs.nixlore.dev>
In-Reply-To: <211598.patch.f73d97ddfa84@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.patch.f73d97ddfa84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1083339823
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -208,19 +236,48 @@ def optionIs(option: Dict[str, Any], key: str, typ: str) -> bool:
> [...]
> +                current = current + 1 if c == '`' else 0
> +                longest = max(current, longest)
> +            # inline literals need a space to separate ticks from content, code blocks
> +            # need newlines. inline literals need one extra tick, code blocks need three.
> +            ticks, sep = ('`' * (longest + (3 if '\n' in code else 1)),
> +                          '\n' if '\n' in code else ' ')
> +            code = f"{ticks}{sep}{code}{sep}{ticks}"
> +            if '\n' in code:

Probably doesn't matter too much but I'd factor out `multiline = '\n' in code`
