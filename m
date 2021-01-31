From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages: init xenstore, xenstore_transport, vchan, tls-mirage, conduit-mirage and cohttp-mirage
Date: Sun, 31 Jan 2021 14:13:51 +0000
Message-ID: <109621.rc567432401@nixpkgs.nixlore.dev>
In-Reply-To: <109621.rc566392389@nixpkgs.nixlore.dev>
References: <109621@nixpkgs.nixlore.dev> <109621.rc566392389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109621#discussion_r567432401
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/xenstore_transport/default.nix b/pkgs/development/ocaml-modules/xenstore_transport/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xapi-project";
> +    repo = "ocaml-xenstore-clients";
> +    rev = "v${version}";
> +    sha256 = "1kxxd9i4qiq98r7sgvl59iq2ni7y6drnv48qj580q5cyiyyc85q3";
> +  };
> +
> +  propagatedBuildInputs = [ xenstore lwt ];

Hm, I triggered it as well now in a `nixpkgs-review` with OCaml 4.10. Weird.

```
builder for '/nix/store/5fxwkbvnmjg61dxi60dsqysxgjg6gmri-ocaml4.10.0-xenstore_transport-1.3.0.drv' failed with exit code 1; last 10 log lines:
  building
  File "/nix/store/1f7xs83sak49nmkkhsbkd8m2bxy1mn1z-ocaml4.10.0-xenstore-2.1.1/lib/ocaml/4.10.0/site-lib/xenstore/dune-package", line 10, characters 19-31:
  10 |  (requires cstruct stdlib-shims)
                          ^^^^^^^^^^^^
  Error: Library "stdlib-shims" not found.
  -> required by library "xenstore" in
     /nix/store/1f7xs83sak49nmkkhsbkd8m2bxy1mn1z-ocaml4.10.0-xenstore-2.1.1/lib/ocaml/4.10.0/site-lib/xenstore
  Hint: try:
    dune external-lib-deps --missing -p xenstore_transport -j 8 @install
```
