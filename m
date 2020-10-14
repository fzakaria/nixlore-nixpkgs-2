From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perlPackages.AppMusicChordPro: init at 0.977
Date: Wed, 14 Oct 2020 09:42:38 +0000
Message-ID: <100295.rc504543398@nixpkgs.nixlore.dev>
In-Reply-To: <100295.patch.f37f5381b106@nixpkgs.nixlore.dev>
References: <100295@nixpkgs.nixlore.dev> <100295.patch.f37f5381b106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100295#discussion_r504543398
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -597,6 +597,28 @@ let
> [...]
> +    buildInputs = [ PodParser ];
> +    propagatedBuildInputs = [ AppPackager FileLoadLines IOString ImageInfo PDFAPI2 StringInterpolateNamed TextLayout ]
> +        ++ stdenv.lib.optional (!stdenv.isDarwin) [ Wx ];
> +      nativeBuildInputs = stdenv.lib.optional stdenv.isDarwin shortenPerlShebang;
> +      postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
> +        shortenPerlShebang $out/bin/chordpro
> +        rm $out/bin/wxchordpro # Wx not supported on darwin
> +      '';

Sorry, the indentation on these lines are a bit off. Should align with `propagatedBuildInputs` above.
