From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.7.4 -> 0.8.2
Date: Thu, 04 Mar 2021 04:40:08 +0000
Message-ID: <115034.rc587099835@nixpkgs.nixlore.dev>
In-Reply-To: <115034.patch.d727933e391e@nixpkgs.nixlore.dev>
References: <115034@nixpkgs.nixlore.dev> <115034.patch.d727933e391e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115034#discussion_r587099835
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

nit: Because solc is kind of security-critical. I'm not sure if it is a good idea to disable tests (especially when nix has some uncommon build behavior). Is there a compromised way to keep the test?
