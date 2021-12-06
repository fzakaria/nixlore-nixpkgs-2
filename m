From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blahtexml: init at 0.9+unstable=20200516
Date: Mon, 06 Dec 2021 22:28:31 +0000
Message-ID: <147594.rc763454177@nixpkgs.nixlore.dev>
In-Reply-To: <147594.rc757962418@nixpkgs.nixlore.dev>
References: <147594@nixpkgs.nixlore.dev> <147594.rc757962418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147594#discussion_r763454177
X-GitHub-Login: AndersonTorres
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

This is a bit strange. Here, Emacs aligned them in the same column...
