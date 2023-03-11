From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: add support for examples
Date: Sat, 11 Mar 2023 14:08:55 +0000
Message-ID: <220116.rc1133088992@nixpkgs.nixlore.dev>
In-Reply-To: <220116.patch.1a42c50c9627@nixpkgs.nixlore.dev>
References: <220116@nixpkgs.nixlore.dev> <220116.patch.1a42c50c9627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220116#discussion_r1133088992
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -402,13 +402,26 @@ def walk_and_emit(toc: TocEntry, depth: int) -> list[str]:
> [...]
> +                for i, ex in enumerate(toc.examples)
> +            ]
> +            examples = (
> +                ''
> +                '**List of Examples**'
> +                f'<dl>{"".join(examples_entries)}</dl>'
> +                ''
> +            )

What is the point of definition list with just terms and no definitions?
