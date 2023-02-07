From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/manual: optionally render configuration.nix.5 directly from MD
Date: Tue, 07 Feb 2023 13:37:52 +0000
Message-ID: <214292.rc1098670569@nixpkgs.nixlore.dev>
In-Reply-To: <214292.rc1098653971@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev> <214292.rc1098653971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292#discussion_r1098670569
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/types.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/types.py
> @@ -7,7 +7,9 @@
> [...]
>  Option = dict[str, str | dict[str, str] | list[OptionLoc]]
>  
> -RenderedOption = NamedTuple('RenderedOption', [('loc', list[str]),
> -                                               ('lines', list[str])])
> +class RenderedOption(NamedTuple):
> +    loc: list[str]
> +    lines: list[str]
> +    links: Optional[list[str]] = None

"link detection hasn't been done" vs "no links found". we probably don't need to make that distinction, but it seemed like a good bit of debugging info to have.
