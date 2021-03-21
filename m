From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp, lsp, jsonrpc: allow overriding the source globally
Date: Sun, 21 Mar 2021 18:57:15 +0000
Message-ID: <117133.rc598322193@nixpkgs.nixlore.dev>
In-Reply-To: <117133.patch.669cfc195fe4@nixpkgs.nixlore.dev>
References: <117133@nixpkgs.nixlore.dev> <117133.patch.669cfc195fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117133#discussion_r598322193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildInputs = [ yojson stdlib-shims ocaml-syntax-shims ppx_yojson_conv_lib result ];
> +
> +  meta = with lib; {
> +    description = "Jsonrpc protocol implementation in OCaml";
> +    license = lib.licenses.isc;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.symphorien maintainers.marsam ];

```suggestion
    maintainers = with maintainers; [ symphorien marsam ];
```
