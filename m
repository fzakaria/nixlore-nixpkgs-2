From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: use multiprocessing for options
Date: Fri, 17 Feb 2023 21:07:29 +0000
Message-ID: <216333.rc1110363460@nixpkgs.nixlore.dev>
In-Reply-To: <216333.patch.9430bdf722fd@nixpkgs.nixlore.dev>
References: <216333@nixpkgs.nixlore.dev> <216333.patch.9430bdf722fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216333#discussion_r1110363460
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -148,15 +151,36 @@ def _convert_one(self, option: dict[str, Any]) -> list[str]:
> [...]
>          return [ l for part in blocks for l in part ]
>  
> +    # this could return a TState parameter, but that does not allow dependent types and
> +    # will cause headaches when using BaseConverter as a type bound anywhere. Any is the
> +    # next best thing we can use, and since this is internal it will be mostly safe.
> +    @abstractmethod
> +    def _prepare_fork(self) -> Any: raise NotImplementedError()
> +    # this should return python 3.11's Self instead of Any to ensure that a prepare+finish

Not returning `Any` any more.
