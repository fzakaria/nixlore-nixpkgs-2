From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: build manpages from xml
Date: Mon, 28 Sep 2020 22:00:01 +0000
Message-ID: <99018.rc496260379@nixpkgs.nixlore.dev>
In-Reply-To: <99018.rc496244895@nixpkgs.nixlore.dev>
References: <99018@nixpkgs.nixlore.dev> <99018.rc496244895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99018#discussion_r496260379
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -43,10 +46,22 @@ stdenv.mkDerivation rec {
> [...]
> +    for file in doc/*.xml doc/*.xml.in; do
> +      substituteInPlace "$file" --replace "http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd" \
> +        "${docbook_xml_dtd_44}/xml/dtd/docbook/docbookx.dtd"
> +    done
> +  '';
> +
> +  preBuild = ''
> +    makeFlagsArray+=XMLTO="${xmlto}/bin/xmlto -x ${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"

Done, thanks! I wasn't sure how to deal with this and that is much cleaner.
