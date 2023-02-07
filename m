From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/manual: optionally render configuration.nix.5 directly from MD
Date: Tue, 07 Feb 2023 12:57:39 +0000
Message-ID: <214292.rc1098625882@nixpkgs.nixlore.dev>
In-Reply-To: <214292.patch.9856d9acc690@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev> <214292.patch.9856d9acc690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292#discussion_r1098625882
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -120,23 +122,28 @@ def _convert_one(self, option: dict[str, Any]) -> list[str]:
> [...]
> -            result += self._render_decl_def("Defined by", defs)
> +            result.append(self._render_decl_def("Defined by", defs))
>  
> -        return result
> +        for part in [ p for p in result[0:-1] if p ]:
> +            part.append(self.__option_block_separator__)
> +
> +        return [ l for part in result for l in part ]

I wish Python had a richer standard library, something like Haskell’s [`intercalate`](https://hackage.haskell.org/package/base-4.17.0.0/docs/Data-List.html#v:intercalate).
