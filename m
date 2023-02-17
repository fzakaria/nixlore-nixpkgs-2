From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: use multiprocessing for options
Date: Fri, 17 Feb 2023 21:49:00 +0000
Message-ID: <216333.rc1110398923@nixpkgs.nixlore.dev>
In-Reply-To: <216333.rc1110388981@nixpkgs.nixlore.dev>
References: <216333@nixpkgs.nixlore.dev> <216333.rc1110388981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216333#discussion_r1110398923
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -148,15 +151,36 @@ def _convert_one(self, option: dict[str, Any]) -> list[str]:
> [...]
> +    @abstractmethod
> +    def _prepare_fork(self) -> Any: raise NotImplementedError()
> +    # this should return python 3.11's Self instead to ensure that a prepare+finish
> +    # round-trip ends up with an object of the same type. for now we'll use BaseConverter
> +    # since it's good enough so far.
> +    @classmethod
> +    @abstractmethod
> +    def _finish_fork(cls, a: Any) -> BaseConverter: raise NotImplementedError()

that section applies to shared resources (which are multiprocessing-aware), not to the kind of objects we're dealing with. we've also experimented with making our objects multiprocessing-aware to allow sharing, but that turned to be more costly than it was worth.
