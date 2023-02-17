From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: use multiprocessing for options
Date: Fri, 17 Feb 2023 20:29:15 +0000
Message-ID: <216333.rc1110326174@nixpkgs.nixlore.dev>
In-Reply-To: <216333.rc1110322440@nixpkgs.nixlore.dev>
References: <216333@nixpkgs.nixlore.dev> <216333.rc1110322440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216333#discussion_r1110326174
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -148,15 +149,34 @@ def _convert_one(self, option: dict[str, Any]) -> list[str]:
>  
>          return [ l for part in blocks for l in part ]
>  
> +    # in the absence of a Self type we'll type both of these as Any.
> +    # in 3.11 we get Self, at which point _prepare_fork can return a typevar and
> +    # _finish_fork can return another, both bound by the deriving classes to
> +    # (whatever) and Self.

ideally we'd [CRTP](https://en.wikipedia.org/wiki/Curiously_recurring_template_pattern) this and make these two `(self) -> TState` and `(cls, TState) -> Derived` respectively. but now that you mention it, maybe deferred annotations parsing can do this already. :thinking:
