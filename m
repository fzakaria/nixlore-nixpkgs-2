From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: add support for examples
Date: Sat, 11 Mar 2023 14:29:16 +0000
Message-ID: <220116.rc1133091289@nixpkgs.nixlore.dev>
In-Reply-To: <220116.rc1133088992@nixpkgs.nixlore.dev>
References: <220116@nixpkgs.nixlore.dev> <220116.rc1133088992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220116#discussion_r1133091289
X-GitHub-Login: pennae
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

same as above, that's what docbook-xsl emits. not quite happy with it either, we can change that when 23.05 is out and docbook support can be dropped from unstable.
