From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: support cross-compilation by disabling introspection and gtk_doc
Date: Fri, 21 May 2021 22:09:58 +0000
Message-ID: <123927.rc637258984@nixpkgs.nixlore.dev>
In-Reply-To: <123927.rc637254419@nixpkgs.nixlore.dev>
References: <123927@nixpkgs.nixlore.dev> <123927.rc637254419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123927#discussion_r637258984
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -44,16 +48,18 @@ stdenv.mkDerivation rec {
> [...]
>      # for man pages
>      libxslt
>      docbook-xsl-nons
>      docbook_xml_dtd_43
> -  ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
> +  ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames
> +    ++ lib.optionals withIntrospection [
> +    gi-docgen

It doesn't fail the build, but I'm getting this warning:

```
Found CMake: NO
Run-time dependency gi-docgen found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency gi-docgen

|Executing subproject gi-docgen method meson 
|
|Project name: gi-docgen
|Project version: 2021.3
|Program python3 (jinja2, markdown, markupsafe, pygments, toml, typogrify) found: NO
|
|subprojects/gi-docgen/meson.build:10:0: Exception: python3 is missing modules: jinja2, markdown, markupsafe, pygments, toml, typogrify
```

So I don't think much happens with it either way.

I will re-add it to the buildInputs though.
