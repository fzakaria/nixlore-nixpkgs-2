From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions80: fix xls, disable xmlrpc
Date: Mon, 08 Feb 2021 15:02:19 +0000
Message-ID: <112360.rc572115923@nixpkgs.nixlore.dev>
In-Reply-To: <112360.rc571959287@nixpkgs.nixlore.dev>
References: <112360@nixpkgs.nixlore.dev> <112360.rc571959287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112360#discussion_r572115923
X-GitHub-Login: ajs124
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

Oops, I'll move it back.
