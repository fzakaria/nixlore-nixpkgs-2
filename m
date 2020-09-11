From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: init Catalyst::Authentication::Store::LDAP at 1.016 (and dependencies)
Date: Fri, 11 Sep 2020 22:13:54 +0000
Message-ID: <97673.rc487313710@nixpkgs.nixlore.dev>
In-Reply-To: <97673.patch.24aedc9a1437@nixpkgs.nixlore.dev>
References: <97673@nixpkgs.nixlore.dev> <97673.patch.24aedc9a1437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97673#discussion_r487313710
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14584,6 +14599,47 @@ let
> [...]
> +  NetLDAPServerTest = buildPerlPackage {
> +    pname = "Net-LDAP-Server-Test";
> +    version = "0.22";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/K/KA/KARMAN/Net-LDAP-Server-Test-0.22.tar.gz";
> +      sha256 = "13idip7jky92v4adw60jn2gcc3zf339gsdqlnc9nnvqzbxxp285i";
> +    };
> +    propagatedBuildInputs = [ NetLDAP NetLDAPServer TestMore DataDump NetLDAPSID ];

```suggestion
    propagatedBuildInputs = [ NetLDAPServer TestMore DataDump NetLDAPSID ];
```

`NetLDAPServer` includes `NetLDAP`
