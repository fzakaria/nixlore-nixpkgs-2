From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp, lsp, jsonrpc: allow overriding the source globally
Date: Sun, 21 Mar 2021 18:25:16 +0000
Message-ID: <117133.rc598318514@nixpkgs.nixlore.dev>
In-Reply-To: <117133.rc598318334@nixpkgs.nixlore.dev>
References: <117133@nixpkgs.nixlore.dev> <117133.rc598318334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117133#discussion_r598318514
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
> @@ -0,0 +1,41 @@
> [...]
> +, octavius
> +, dune-build-info
> +, uutf
> +, csexp
> +, cmdliner
> +}:
> +
> +buildDunePackage {

You can often do something like

```nix
  meta = jsonrpc.meta // {
    description = "…";
    # other differing fields…
  };
```
