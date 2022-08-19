From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Fri, 19 Aug 2022 12:02:45 +0000
Message-ID: <179962.rc950118692@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc950026356@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc950026356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r950118692
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/common.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/common.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "DTD schemas for SGML variant of DocBook ${version}";
> +    maintainers = [ ];

To be honest, I already spent too much time on this.

The package is providing and ancient and dead version of a standard, no maintenance will occur other than occasional tree-wide initiatives, just like there were no changes since the schemas were introduced in 2011 and 2013 resp.

If someone knows what license this is, they can feel free to fill it in but I could not bother:

> Copyright 1992-2002 HaL Computer Systems, Inc., O'Reilly & Associates, Inc., ArborText, Inc., Fujitsu Software Corporation, Norman Walsh, Sun Microsystems, Inc., and the Organization for the Advancement of Structured Information Standards (OASIS).
> 
> $Id: docbookx.dtd,v 1.13 2002/07/17 15:26:16 nwalsh Exp $
> 
> Permission to use, copy, modify and distribute the DocBook XML DTD and its accompanying documentation for any purpose and without fee is hereby granted in perpetuity, provided that the above copyright notice and this paragraph appear in all copies.  The copyright holders make no representation about the suitability of the DTD for any purpose.  It is provided "as is" without expressed or implied warranty.
> 
> If you modify the DocBook DTD in any way, except for declaring and referencing additional sets of general entities and declaring additional notations, label your DTD as a variant of DocBook.  See the maintenance documentation for more information.

It looks close to either https://spdx.org/licenses/ISC.html or https://spdx.org/licenses/HPND.html but not really.
