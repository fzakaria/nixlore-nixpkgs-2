From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp, lsp, jsonrpc: allow overriding the source globally
Date: Sun, 21 Mar 2021 19:01:14 +0000
Message-ID: <117133.rc598322712@nixpkgs.nixlore.dev>
In-Reply-To: <117133.patch.669cfc195fe4@nixpkgs.nixlore.dev>
References: <117133@nixpkgs.nixlore.dev> <117133.patch.669cfc195fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117133#discussion_r598322712
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/default.nix b/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
> @@ -1,78 +1,15 @@
> [...]
> -  inherit preBuild;
> +  inherit (lsp) preBuild;
>  
> -  buildInputs = buildInputs ++ [ lsp ];
> +  buildInputs = lsp.buildInputs ++ [ lsp ];
>  
> -  meta = with lib; {
> +  meta = with lib; jsonrpc.meta // {

Minor nit, `with lib;` is not necessary here.
