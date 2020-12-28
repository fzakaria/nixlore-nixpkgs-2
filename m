From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf: fix cross compilation
Date: Mon, 28 Dec 2020 16:57:07 +0000
Message-ID: <107808.rc549415702@nixpkgs.nixlore.dev>
In-Reply-To: <107808.rc549408685@nixpkgs.nixlore.dev>
References: <107808@nixpkgs.nixlore.dev> <107808.rc549408685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107808#discussion_r549415702
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dconf/default.nix b/pkgs/development/libraries/dconf/default.nix
> @@ -30,27 +33,26 @@ stdenv.mkDerivation rec {
> [...]
>      libxslt
>      libxml2
>      glib
> -    gtk-doc
>      docbook-xsl-nons
>      docbook_xml_dtd_42
> -  ];
> +  ] ++ stdenv.lib.optional (!isCross) gtk-doc;

xsltproc and docbook are apprently still needed for man page generation. I was able to remove libxml2 entirely, and pushed it in a second commit on top.
