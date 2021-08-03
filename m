From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.SQLTranslator: fix some scripts issues
Date: Tue, 03 Aug 2021 14:45:05 +0000
Message-ID: <131414.rc681829782@nixpkgs.nixlore.dev>
In-Reply-To: <131414.patch.d65cee7b07f7@nixpkgs.nixlore.dev>
References: <131414@nixpkgs.nixlore.dev> <131414.patch.d65cee7b07f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131414#discussion_r681829782
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18805,8 +18805,14 @@ let
>        url = "mirror://cpan/authors/id/I/IL/ILMARI/SQL-Translator-1.62.tar.gz";
>        sha256 = "096fq62iphmxgcfcayg4i0wf09y1rl1ar6hrcxfqsbrsmkwlzk8a";
>      };
> -    buildInputs = [ FileShareDirInstall JSONMaybeXS TestDifferences TestException XMLWriter YAML ];
> -    propagatedBuildInputs = [ CarpClan DBI FileShareDir Moo PackageVariant ParseRecDescent TryTiny ];
> +    buildInputs = [ shortenPerlShebang FileShareDirInstall JSONMaybeXS TestDifferences TestException XMLWriter YAML ];

`shortenPerlShebang` should be in `nativeBuildInputs`
