From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-render-docs: add more options format converters
Date: Fri, 17 Feb 2023 23:25:12 +0000
Message-ID: <214709.rc1110443075@nixpkgs.nixlore.dev>
In-Reply-To: <214709.patch.0afadc45330d@nixpkgs.nixlore.dev>
References: <214709@nixpkgs.nixlore.dev> <214709.patch.0afadc45330d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214709#discussion_r1110443075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py
> @@ -28,18 +28,18 @@
> [...]
>      return s.translate(_md_escape_table)
>  
> -def md_make_code(code: str) -> str:
> +def md_make_code(code: str, info: str = "", multiline: Optional[bool] = None) -> str:
>      # for multi-line code blocks we only have to count ` runs at the beginning
>      # of a line, but this is much easier.
> -    multiline = '\n' in code
> +    multiline = '\n' in code if not info and not multiline else True

`multiline or info != "" or '\n' in code`?
