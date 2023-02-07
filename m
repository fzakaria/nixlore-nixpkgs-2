From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/manual: optionally render configuration.nix.5 directly from MD
Date: Tue, 07 Feb 2023 13:37:45 +0000
Message-ID: <214292.rc1098670480@nixpkgs.nixlore.dev>
In-Reply-To: <214292.rc1098660587@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev> <214292.rc1098660587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292#discussion_r1098670480
X-GitHub-Login: pennae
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

elsewhere maybe, here probably not. the manpage is gigantic and the extra cost of these would almost certainly show up. we could add a big comment explaining the bits of roff we use in manpage.py though?
