From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: use multiprocessing for options
Date: Fri, 17 Feb 2023 20:52:31 +0000
Message-ID: <216333.rc1110345575@nixpkgs.nixlore.dev>
In-Reply-To: <216333.patch.9430bdf722fd@nixpkgs.nixlore.dev>
References: <216333@nixpkgs.nixlore.dev> <216333.patch.9430bdf722fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216333#discussion_r1110345575
X-GitHub-Login: jtojnar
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

Ugh, TIL:

```python
def foo(state = []):
    print(state)
    state.append(5)

foo()
foo()
```

```
[]
[5]
```

That’s just evil.
