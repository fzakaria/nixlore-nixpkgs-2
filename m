From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/manual: optionally render configuration.nix.5 directly from MD
Date: Tue, 07 Feb 2023 13:29:05 +0000
Message-ID: <214292.rc1098660587@nixpkgs.nixlore.dev>
In-Reply-To: <214292.patch.9856d9acc690@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev> <214292.patch.9856d9acc690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292#discussion_r1098660587
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -258,6 +266,101 @@ def finalize(self) -> str:
> [...]
> +        return [
> +            f'\\fI{man_escape(header)}:\\fP',
> +        ]
> +
> +    def _decl_def_entry(self, href: Optional[str], name: str) -> list[str]:
> +        return [
> +            '.RS 4',
> +            f'\\fB{man_escape(name)}\\fP',

Would it make sense to create human readable aliases as functions/constants?

```suggestion
            f'{format(Bold)}{man_escape(name)}{format(Plain)}',
```

Or is it too much work to be worth it?
