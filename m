From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: use multiprocessing for options
Date: Fri, 17 Feb 2023 22:24:35 +0000
Message-ID: <216333.rc1110417501@nixpkgs.nixlore.dev>
In-Reply-To: <216333.patch.9430bdf722fd@nixpkgs.nixlore.dev>
References: <216333@nixpkgs.nixlore.dev> <216333.patch.9430bdf722fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216333#discussion_r1110417501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -148,15 +151,36 @@ def _convert_one(self, option: dict[str, Any]) -> list[str]:
> [...]
>      def _render_option(self, name: str, option: dict[str, Any]) -> RenderedOption:
>          try:
>              return RenderedOption(option['loc'], self._convert_one(option))
>          except Exception as e:
>              raise Exception(f"Failed to render option {name}") from e
>  
> +    @classmethod
> +    def _init_parallel_render(cls, arg: Any) -> Any:

Should not this return `BaseConverter` too? Or maybe use rename `_finish_fork` to this and drop this?
