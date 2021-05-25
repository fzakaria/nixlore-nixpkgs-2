From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: cross compilation
Date: Tue, 25 May 2021 19:14:55 +0000
Message-ID: <123712.rc639115396@nixpkgs.nixlore.dev>
In-Reply-To: <123712.rc637400393@nixpkgs.nixlore.dev>
References: <123712@nixpkgs.nixlore.dev> <123712.rc637400393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123712#discussion_r639115396
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -43,24 +57,28 @@ stdenv.mkDerivation {
> [...]
>  
>    buildInputs = [ glib freetype cairo ] # recommended by upstream
> +    ++ lib.optional (withIntrospection) gobject-introspection
>      ++ lib.optionals withCoreText [ ApplicationServices CoreText ];
>  
> -  propagatedBuildInputs = []
> +  propagatedBuildInputs = [ ]
>      ++ optional withGraphite2 graphite2

Done.
