From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: cross compilation
Date: Sun, 23 May 2021 16:27:34 +0000
Message-ID: <123712.rc637570309@nixpkgs.nixlore.dev>
In-Reply-To: <123712.rc637400393@nixpkgs.nixlore.dev>
References: <123712@nixpkgs.nixlore.dev> <123712.rc637400393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123712#discussion_r637570309
X-GitHub-Login: Ericson2314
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

I actually kinda like this style, easier to rearrange lines later.
