From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: cross compilation
Date: Sat, 22 May 2021 12:50:11 +0000
Message-ID: <123712.rc637400393@nixpkgs.nixlore.dev>
In-Reply-To: <123712.patch.dd28a8617d76@nixpkgs.nixlore.dev>
References: <123712@nixpkgs.nixlore.dev> <123712.patch.dd28a8617d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123712#discussion_r637400393
X-GitHub-Login: SuperSandro2000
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

```suggestion
  propagatedBuildInputs = optional withGraphite2 graphite2
```
