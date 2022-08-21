From: "bhootd" <bhootd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] promise_jsoo: init at 0.3.1
Date: Sun, 21 Aug 2022 19:33:28 +0000
Message-ID: <172194.rc950890355@nixpkgs.nixlore.dev>
In-Reply-To: <172194.rc879835220@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev> <172194.rc879835220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194#discussion_r950890355
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = [
> +    js_of_ocaml
> +    ppxlib
> +    js_of_ocaml-ppx
> +    gen_js_api
> +  ];
> +  propagatedBuildInputs = [ ojs ];

Yes. I am using that package here - https://github.com/jayesh-bhoot/pin-unpin-tab/blob/master/flake.nix

I am able to `dune build` and test the add-on.

The way I reason about this is:

`ojs` is a runtime dependency of `gen_js_api`. So, whichever package depends on `gen_js_api` should need `ojs` while building the package (i.e., `gen_js_api`'s runtime). So `ojs` should be available while building this package.

Now, X listed under `propagatedBuildInputs` in derivation A implies that if derivation B lists A under its `buildInputs`, then B will have X available automatically. So B would only have to specify A in its own `buildInputs`, and not explicitly keep track of X as well.

So, inside A.nix: `propagatedBuildInputs = [ X ];`.
Inside B.nix: `buildInputs = [ A ];`.
Now, X is available to B too.

With this in mind, `gen_js_api` derivation (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/gen_js_api/default.nix) already lists `ojs` under its `propagatedBuildInputs`. So `promise_jsoo` which depends on `gen_js_api` need not depend explicitly on `ojs` too.

Of course, I am still learning all this. Let me know if I am wrong.
