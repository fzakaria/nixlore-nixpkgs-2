From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileMap: add perlPreHook for $LD override
Date: Wed, 10 Mar 2021 11:04:42 +0000
Message-ID: <115672.rc591363802@nixpkgs.nixlore.dev>
In-Reply-To: <115672.rc591261672@nixpkgs.nixlore.dev>
References: <115672@nixpkgs.nixlore.dev> <115672.rc591261672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115672#discussion_r591363802
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -8016,6 +8016,7 @@ let
>        url = "mirror://cpan/authors/id/L/LE/LEONT/File-Map-0.67.tar.gz";
>        sha256 = "1hpv4aprgypjxjx1kzbjnf6r29a98rw7mndlinixzk62vyz5sy0j";
>      };
> +    perlPreHook = "export LD=$CC";

For consistency with hundred similar cases among `perl-packages.nix`.

If all of them have `if stdenv.isDarwin` and this one does not, it is to read (by a future refactorer who will put `"export LD=$CC"` into `buildPerlPackage`) as "this case is special, unlike the others it is not darwin-only, NixOS needs it as well".

You can imagine how many such ruins over there are still supported, because their scope of application were not in the code or the comments
