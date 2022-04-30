From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Sat, 30 Apr 2022 11:46:40 +0000
Message-ID: <170952.rc862347016@nixpkgs.nixlore.dev>
In-Reply-To: <170952.patch.aeeb5ebd00ad@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.patch.aeeb5ebd00ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r862347016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalld/default.nix b/pkgs/applications/networking/firewalld/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    pygobject3
> +  ] ++ lib.optionals withGui [
> +    pyqt5
> +    pyqt5_sip
> +  ]);
> +
> +  configureFlags = [
> +    "--with-xml-catalog=${docbook_xsl}/xml/xsl/docbook/catalog.xml"

`findXMLCatalogs` should set the `XML_CATALOG_FILES` variable automatically.
