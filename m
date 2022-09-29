From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetLDAP: Use ldapi socket location from openldap
Date: Thu, 29 Sep 2022 18:01:17 +0000
Message-ID: <193555.rc983870406@nixpkgs.nixlore.dev>
In-Reply-To: <193555.rc983869367@nixpkgs.nixlore.dev>
References: <193555@nixpkgs.nixlore.dev> <193555.rc983869367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193555#discussion_r983870406
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19420,6 +19420,12 @@ let
>        url = "mirror://cpan/authors/id/M/MA/MARSCHAP/perl-ldap-0.66.tar.gz";
>        hash = "sha256-CSY85hZugMmNaJ1B0JmVuBM4n9Bpt4RgH23Ff44rQQI=";
>      };
> +    # ldapi socket location should match the one compiled into the openldap package
> +    postPatch = ''
> +      for f in lib/Net/LDAPI.pm lib/Net/LDAP/Util.pm lib/Net/LDAP.pod lib/Net/LDAP.pm; do
> +        sed -i 's:/var/run/ldapi:/run/openldap/ldapi:g' "$f"

Hm? That would result in `/var/run/openldap/ldapi`. We could just not use the compat symlink anymore
