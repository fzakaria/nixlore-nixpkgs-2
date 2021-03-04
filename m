From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.7.4 -> 0.8.2
Date: Thu, 04 Mar 2021 09:27:17 +0000
Message-ID: <115034.rc587300550@nixpkgs.nixlore.dev>
In-Reply-To: <115034.rc587099835@nixpkgs.nixlore.dev>
References: <115034@nixpkgs.nixlore.dev> <115034.rc587099835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115034#discussion_r587300550
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -10,69 +20,98 @@ assert z3Support -> z3 != null && lib.versionAtLeast z3.version "4.6.0";
> [...]
> +    nativeBuildInputs = [ cmake ];
> +    buildInputs = [ boost ]
> +      ++ lib.optionals z3Support [ z3 ]
> +      ++ lib.optionals cvc4Support [ cvc4 cln gmp ];
> +    checkInputs = [ ncurses python3 ];
> +
> +    # tests take 60+ minutes to complete, only run as part of passthru tests
> +    doCheck = false;

Ack
