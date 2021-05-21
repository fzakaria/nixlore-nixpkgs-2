From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: support cross-compilation by disabling introspection and gtk_doc
Date: Fri, 21 May 2021 22:31:51 +0000
Message-ID: <123927.rc637268504@nixpkgs.nixlore.dev>
In-Reply-To: <123927.rc637254419@nixpkgs.nixlore.dev>
References: <123927@nixpkgs.nixlore.dev> <123927.rc637254419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123927#discussion_r637268504
X-GitHub-Login: jtojnar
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

That sounds like pkg-config cannot find gi-docgen.
