From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: use multiprocessing for options
Date: Fri, 17 Feb 2023 20:57:14 +0000
Message-ID: <216333.rc1110350960@nixpkgs.nixlore.dev>
In-Reply-To: <216333.rc1110345575@nixpkgs.nixlore.dev>
References: <216333@nixpkgs.nixlore.dev> <216333.rc1110345575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216333#discussion_r1110350960
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/parallel.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/parallel.py
> @@ -0,0 +1,42 @@
> [...]
> +        (cls.fn, cls.state_fn, cls.state_arg) = args
> +
> +    @classmethod
> +    def map(cls: Any, arg: Any, state: Any = []) -> Any:
> +        # if a Pool initializer throws it'll just be retried, leading to endless loops.
> +        # doing the proper initialization only on first use avoids this.
> +        if not state:
> +            state.append(cls.state_fn(cls.state_arg))

it is. very useful for *exactly* this kind of hack though. wouldn't even be necessary if multiprocessing.Pool didn't get into an infinite loop if the passed initializer throws ... :unamused:
