From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileMap: add perlPreHook for $LD override
Date: Thu, 18 Mar 2021 03:32:22 +0000
Message-ID: <115672.rc596528148@nixpkgs.nixlore.dev>
In-Reply-To: <115672.rc591261672@nixpkgs.nixlore.dev>
References: <115672@nixpkgs.nixlore.dev> <115672.rc591261672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115672#discussion_r596528148
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -8016,6 +8016,7 @@ let
>        url = "mirror://cpan/authors/id/L/LE/LEONT/File-Map-0.67.tar.gz";
>        sha256 = "1hpv4aprgypjxjx1kzbjnf6r29a98rw7mndlinixzk62vyz5sy0j";
>      };
> +    perlPreHook = "export LD=$CC";

Based on the above `$Config{ld}` setup, I'm still leaning towards unconditional `export LD=$CC`.

We should probably revisit refactoring this at the `/development/perl-modules/generic/default.nix` level in another issue for discussion.
