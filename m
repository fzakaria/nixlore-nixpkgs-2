From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/manual: optionally render configuration.nix.5 directly from MD
Date: Tue, 07 Feb 2023 10:43:26 +0000
Message-ID: <214292.rc1098488306@nixpkgs.nixlore.dev>
In-Reply-To: <214292.rc1098460074@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev> <214292.rc1098460074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292#discussion_r1098488306
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -255,24 +257,38 @@ in rec {
> [...]
> +            --param man.break.after.slash 1 \
> +            ${docbook_xsl_ns}/xml/xsl/docbook/manpages/docbook.xsl \
> +            ${manual-combined}/man-pages-combined.xml
> +        ''
> +        else ''
> +          mkdir -p $out/share/man/man5
> +          nixos-render-docs options manpage \
> +            --manpage-urls ${manpageUrls} \

realistically no. going to remove them later.
