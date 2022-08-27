From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxtools: 2.2.1 -> unstable-2021-12-23; tntnet: 2.2.1 -> unstable-2021-03-29
Date: Sat, 27 Aug 2022 20:36:05 +0000
Message-ID: <172976.rc956621114@nixpkgs.nixlore.dev>
In-Reply-To: <172976.patch.6e39dc3430e6@nixpkgs.nixlore.dev>
References: <172976@nixpkgs.nixlore.dev> <172976.patch.6e39dc3430e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172976#discussion_r956621114
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxxtools/default.nix b/pkgs/development/libraries/cxxtools/default.nix
> @@ -1,23 +1,32 @@
> [...]
> +    rev = "31a212fe400b36cc5b9ea0dd76d9b5facfde914d";
> +    hash = "sha256-h7/G5aPnEsGjOL2NrKAnw4VfWTr8o4u574albdqFdjg=";
>    };
>  
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ openssl.dev ];
> +
>    configureFlags = lib.optional stdenv.isAarch64 "--with-atomictype=pthread";

I guess we don't need it anymore, see https://github.com/maekitalo/cxxtools/commit/c5baa0b7756ee88f51ec58fe9a4d3b416266cc9f
