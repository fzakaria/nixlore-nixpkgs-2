From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Sat, 30 Apr 2022 11:40:34 +0000
Message-ID: <170952.rc862346497@nixpkgs.nixlore.dev>
In-Reply-To: <170952.patch.aeeb5ebd00ad@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.patch.aeeb5ebd00ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r862346497
X-GitHub-Login: jtojnar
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

This should be picked up automatically from the XML catalog. Maybe `strictDeps` break the `findXMLCatalogs` setup hook?
