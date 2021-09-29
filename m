From: "rgrinberg" <rgrinberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump ocaml lsp 1.8.3
Date: Wed, 29 Sep 2021 19:26:38 +0000
Message-ID: <139929.rc718819634@nixpkgs.nixlore.dev>
In-Reply-To: <139929.rc718654293@nixpkgs.nixlore.dev>
References: <139929@nixpkgs.nixlore.dev> <139929.rc718654293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139929#discussion_r718819634
X-GitHub-Login: rgrinberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat-rpc-lib/default.nix b/pkgs/development/ocaml-modules/ocamlformat-rpc-lib/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = [ csexp sexplib0 ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ocaml-ppx/ocamlformat";
> +    description = "Auto-formatter for OCaml code (RPC mode)";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Zimmi48 marsam ];

>  And now that I am, I'm surprised that there is no dependency between ocamlformat and ocamlformat-rpc-lib one way or the other.

That's because the ocamlformat binary does not use the protocol to handle formatting requests.

> is packaged here only at version 0.19.0 means that users of ocaml-lsp do not get to choose which version of ocamlformat they use?

`ocamlformat-rpc-lib` is just the library that defines the protocol. So users are only asked to use a version of `ocamlformat-rpc` (not packaged in nix yet) that agrees on the protocol in `ocamlformat-rpc-lib`. Note that if no such version is found, ocamllsp degrades gracefully and simply doesn't offer features that depend on ocamlformat-rpc.
