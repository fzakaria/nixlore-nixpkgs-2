From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: patch out web-ui by default, to drop emscripten
Date: Tue, 29 Dec 2020 11:45:14 +0000
Message-ID: <107513.rc549674554@nixpkgs.nixlore.dev>
In-Reply-To: <107513.rc548747154@nixpkgs.nixlore.dev>
References: <107513@nixpkgs.nixlore.dev> <107513.rc548747154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107513#discussion_r549674554
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -54,20 +56,25 @@ in rustPlatform.buildRustPackage {
> [...]
> -    # needed for the tests
> -    rm -rf test/fixtures/grammars
> -    ln -s ${grammars} test/fixtures/grammars
> +  buildInputs =
> +    lib.optionals stdenv.isDarwin [ Security ];
> +  nativeBuildInputs =
> +    [ which ]
> +    ++ lib.optionals webUISupport [ emscripten ];

The newlines were pretty much intentional. :)
