From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 18:21:42 +0000
Message-ID: <212684.rc1088196859@nixpkgs.nixlore.dev>
In-Reply-To: <212684.patch.4e2e950ab11a@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.patch.4e2e950ab11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088196859
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py
> @@ -10,3 +17,160 @@
> [...]
> +                return self.rules[token.type](tokens[i], tokens, i, options, env)
> +            else:
> +                raise NotImplementedError("md token not supported yet", token)
> +        return "".join(map(lambda arg: do_one(*arg), enumerate(tokens)))
> +
> +    def text(self, token: Token, tokens: Sequence[Token], i: int, options: OptionsDict,
> +             env: MutableMapping[str, Any]) -> str:
> +        raise RuntimeError("md token not supported", token)

Why not use use [`NotImplementedError`](https://docs.python.org/3/library/exceptions.html#NotImplementedError) here as well?
