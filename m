From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook_xml_dtd,docbook_xml_ebnf_dtd,xhtml1: replace name with pname&version
Date: Tue, 08 Mar 2022 11:41:48 +0000
Message-ID: <163137.rc821583126@nixpkgs.nixlore.dev>
In-Reply-To: <163137.patch.94a6a2819334@nixpkgs.nixlore.dev>
References: <163137@nixpkgs.nixlore.dev> <163137.patch.94a6a2819334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163137#discussion_r821583126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -  name = "docbook-xml-ebnf-1.2b1";
> +stdenv.mkDerivation rec {
> +  pname = "docbook-xml-ebnf";
> +  version = "1.2b1";
>  
>    dtd = fetchurl {
> -    url = "http://www.docbook.org/xml/ebnf/1.2b1/dbebnf.dtd";
> +    url = "http://www.docbook.org/xml/ebnf/${version}/dbebnf.dtd";

```suggestion
    url = "https://docbook.org/xml/ebnf/${version}/dbebnf.dtd";
```
