From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.HTTPDaemon: 6.01 -> 6.14, patch for CVE-2022-3108
Date: Fri, 15 Jul 2022 20:20:48 +0000
Message-ID: <181632.rc922491795@nixpkgs.nixlore.dev>
In-Reply-To: <181632.patch.b47afc347d60@nixpkgs.nixlore.dev>
References: <181632@nixpkgs.nixlore.dev> <181632.patch.b47afc347d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181632#discussion_r922491795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10674,11 +10674,16 @@ let
> [...]
> -      sha256 = "1hmd2isrkilf0q0nkxms1q64kikjmcw9imbvrjgky6kh89vqdza3";
> +      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Daemon-6.14.tar.gz";
> +      sha256 = "sha256-8HZ+fzy7gLITE8dh8HrY7SU7zp+i0LqAaz+3LTCbLh0=";
>      };
> +    patches = [
> +      # Patch for CVE-2022-3108, from upstream pre 6.15
> +      ../development/perl-modules/HTTP-Daemon-CVE-2022-3108.patch
> +    ];

Please fetchpatch:
- https://github.com/libwww-perl/HTTP-Daemon/commit/331d5c1d1f0e48e6b57ef738c2a8509b1eb53376
- https://github.com/libwww-perl/HTTP-Daemon/commit/e84475de51d6fd7b29354a997413472a99db70b2
- https://github.com/libwww-perl/HTTP-Daemon/commit/faebad54455c2c2919e234202362570925fb99d1
- https://github.com/libwww-perl/HTTP-Daemon/commit/8dc5269d59e2d5d9eb1647d82c449ccd880f7fd0

https://security-tracker.debian.org/tracker/CVE-2022-31081
