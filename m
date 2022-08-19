From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Fri, 19 Aug 2022 11:41:39 +0000
Message-ID: <179962.rc950104096@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc950027038@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc950027038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r950104096
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -35,18 +43,34 @@ let
> [...]
> +      perl
> +      (if atLeast "13" then docbook_xml_dtd_45 else docbook_xml_dtd_42)
> +      libxslt
> +      docbook-xsl-nons
> +    ] ++ lib.optionals (!atLeast "11") [
> +      opensp # for osx
> +      # Postgres 10 only migrated man pages to XML, not the rest of the docs.
> +      docbook_sgml_dtd_42

That is the schema for XML variant of DocBook, this one is for SGML. As the comment says, the old Postgres version needs both.
