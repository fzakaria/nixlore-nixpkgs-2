From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blahtexml: init at 0.9+unstable=20200516
Date: Sun, 05 Dec 2021 19:06:12 +0000
Message-ID: <147594.rc762602299@nixpkgs.nixlore.dev>
In-Reply-To: <147594.rc757962418@nixpkgs.nixlore.dev>
References: <147594@nixpkgs.nixlore.dev> <147594.rc757962418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147594#discussion_r762602299
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/blahtexml/default.nix b/pkgs/tools/typesetting/tex/blahtexml/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ texlive.combined.scheme-full ];
> +  buildInputs = [ xercesc ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
> +
> +  buildFlags =
> +    [ "doc" ] ++
> +    (if stdenv.isDarwin then
> +      [ "blahtex-mac" "blahtexml-mac" ]
> +    else [ "blahtex-linux" "blahtexml-linux" ]);

Interesting, nixpkgs-fmt aligns `then` and `else` to `(` instead of `if`... a bug probably? Aligning `if/then/else` is definitely more readable.
