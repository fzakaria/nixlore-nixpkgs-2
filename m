From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Thu, 04 Nov 2021 21:25:34 +0000
Message-ID: <142602.rc743214471@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.c3bda5819e65@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.c3bda5819e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r743214471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgml/opensp/default.nix b/pkgs/tools/text/sgml/opensp/default.nix
> @@ -32,10 +32,14 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = lib.optionals stdenv.isCygwin [ autoconf automake libtool ];
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    xmlto
> +    docbook_xml_dtd_412
> +    docbook_xsl
> +  ] ++ lib.optionals stdenv.isCygwin [ autoconf automake libtool ];

```suggestion
```
