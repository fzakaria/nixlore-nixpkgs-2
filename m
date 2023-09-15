From: "algernon" <algernon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: Optional TLS support & other changes
Date: Fri, 15 Sep 2023 19:59:08 +0000
Message-ID: <243131.rc1327727237@nixpkgs.nixlore.dev>
In-Reply-To: <243131.rc1327282093@nixpkgs.nixlore.dev>
References: <243131@nixpkgs.nixlore.dev> <243131.rc1327282093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243131#discussion_r1327727237
X-GitHub-Login: algernon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/riemann-c-client/default.nix b/pkgs/tools/misc/riemann-c-client/default.nix
> @@ -9,20 +13,29 @@ stdenv.mkDerivation rec {
> [...]
> +  outputs = [ "bin" "dev" "out" ];
> +
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ file protobufc ];
> +  buildInputs = [ file protobufc ]
> +    ++ lib.optional withWolfSSL wolfssl
> +    ++ lib.optional withGnuTLS gnutls
> +    ++ lib.optional withJSON json_c

> Is json_c picked up by the config script automatically? 

Yes, it is picked up by configure automatically.

> Is there a reason to not include it by default?

Yeah, I didn't want to introduce a new dependency, I wanted the default configuration to result in the same output as before, with any new features being optional.

With that said, json-c is only used by the CLI, which ends up in the `bin` output, the libraries aren't linked to it... and with the bin/dev/out split, it might make sense to enable json-c by default. I can push an update that does so, I don't mind either way.
