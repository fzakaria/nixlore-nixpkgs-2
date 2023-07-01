From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 16:25:18 +0000
Message-ID: <239636.rc1248888323@nixpkgs.nixlore.dev>
In-Reply-To: <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248888323
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -419,6 +419,19 @@ def walk_and_emit(toc: TocEntry, depth: int) -> list[str]:
> [...]
>                      result.append(f'<dd><dl>{"".join(next_level)}</dl></dd>')
>              return result
> +        def build_list(kind: str, id: str, lst: Sequence[TocEntry]) -> str:
> +            if not lst:
> +                return ""
> +            entries = [
> +                f'<dt>{i + 1}. {e.target.toc_html} <{e.target.href()}></dt>'
> +                for i, e in enumerate(lst)

```suggestion
                f'<dt>{i}. <a href="{e.target.href()}">{e.target.toc_html}</a></dt>'
                for i, e in enumerate(lst, start=1)
```
