From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Mon, 02 May 2022 22:09:01 +0000
Message-ID: <170952.rc863224778@nixpkgs.nixlore.dev>
In-Reply-To: <170952.rc862346497@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.rc862346497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r863224778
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

Looks like it is another instance of [macros](https://github.com/firewalld/firewalld/blob/79efc2535d13d74996cb2058c4873a3429110bbe/m4/jh_path_xml_catalog.m4#L44) not supporting `XML_CATALOG_FILES` environment variable. You can fix it using https://github.com/NixOS/nixpkgs/blob/aae4fc3e877a1eeb253cae1ff619cde20103a62d/pkgs/development/libraries/flatpak/respect-xml-catalog-files-var.patch or https://github.com/NixOS/nixpkgs/blob/aae4fc3e877a1eeb253cae1ff619cde20103a62d/pkgs/os-specific/linux/shadow/respect-xml-catalog-files-var.patch.
