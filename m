From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions80: fix xls, disable xmlrpc
Date: Mon, 08 Feb 2021 11:06:21 +0000
Message-ID: <112360.rc571959287@nixpkgs.nixlore.dev>
In-Reply-To: <112360.patch.b8c532e0615b@nixpkgs.nixlore.dev>
References: <112360@nixpkgs.nixlore.dev> <112360.patch.b8c532e0615b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112360#discussion_r571959287
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -506,8 +506,11 @@ lib.makeScope pkgs.newScope (self: with self; {
>          configureFlags = [ "--enable-xmlreader" ]
>            # Required to build on darwin.
>            ++ lib.optional (lib.versionOlder php.version "7.4") [ "--with-libxml-dir=${libxml2.dev}" ]; }
> -      { name = "xmlrpc";
> +      {
> +        name = "xmlrpc";

Let's move name up just at it was before, that's how we do it for all other places in this file :)
