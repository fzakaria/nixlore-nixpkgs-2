From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] php: Drop PHP 7.4
Date: Wed, 25 May 2022 17:25:01 +0000
Message-ID: <174555.rc881925079@nixpkgs.nixlore.dev>
In-Reply-To: <174555.patch.9ec41c8875c0@nixpkgs.nixlore.dev>
References: <174555@nixpkgs.nixlore.dev> <174555.patch.9ec41c8875c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174555#discussion_r881925079
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -561,8 +537,6 @@ lib.makeScope pkgs.newScope (self: with self; {
>          {
>            name = "xmlrpc";
>            buildInputs = [ libxml2 libiconv ];
> -          # xmlrpc was unbundled in 8.0 https://php.watch/versions/8.0/xmlrpc
> -          enable = lib.versionOlder php.version "8.0";

This is actually the opposite, we need to remove the xmlrpc extension.
