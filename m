From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: use multiprocessing for options
Date: Fri, 17 Feb 2023 21:42:36 +0000
Message-ID: <216333.rc1110393982@nixpkgs.nixlore.dev>
In-Reply-To: <216333.rc1110388981@nixpkgs.nixlore.dev>
References: <216333@nixpkgs.nixlore.dev> <216333.rc1110388981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216333#discussion_r1110393982
X-GitHub-Login: jtojnar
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

Looks like “Explicitly pass resources to child processes” section of the [multiprocessing programming guidelines](https://docs.python.org/3/library/multiprocessing.html#multiprocessing-programming) applies. Apparently, it is mostly GC thing. I would expect the closure to be live while the process is running but not sure how to know for certain other than diving into the CPython source code.
