From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Mon, 02 May 2022 21:00:33 +0000
Message-ID: <170952.rc863187091@nixpkgs.nixlore.dev>
In-Reply-To: <170952.rc862346497@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.rc862346497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r863187091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalld/default.nix b/pkgs/applications/networking/firewalld/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-w8TbovIhOhJAUZWbKdBd/+db8Hro/ttlxWZDcrCXX4Q=";
> +  };
> +
> +  postPatch = ''
> +    for file in doc/xml/transform-{html,man}.xsl.in; do
> +      substituteInPlace $file \
> +        --replace "http://docbook.sourceforge.net/release/xsl/current" "${docbook_xsl}/xml/xsl/docbook"

It does not even when strictDeps is disabled

```
...
checking for XML catalog (/nix/store/38yqc26w1vggk6mj4h3ra2n6nwz116ff-docbook-xsl-nons-1.79.2/xml/xsl/docbook/catalog.xml)... found
checking for xmlcatalog... /nix/store/rdrsw346kxmgww2w1wwrqry7l3v61wmf-libxml2-2.9.13-bin/bin/xmlcatalog
checking for DocBook XSL Stylesheets in XML catalog... found
...
I/O error : Attempt to load network entity http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl
warning: failed to load external entity "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl"
compilation error: file transform-man.xsl line 7 element import
xsl:import : unable to load http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl
...
```
