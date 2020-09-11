From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: init Catalyst::Authentication::Store::LDAP at 1.016 (and dependencies)
Date: Fri, 11 Sep 2020 22:12:50 +0000
Message-ID: <97673.rc487313440@nixpkgs.nixlore.dev>
In-Reply-To: <97673.patch.24aedc9a1437@nixpkgs.nixlore.dev>
References: <97673@nixpkgs.nixlore.dev> <97673.patch.24aedc9a1437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97673#discussion_r487313440
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1674,6 +1674,21 @@ let
> [...]
> +    pname = "Catalyst-Authentication-Store-LDAP";
> +    version = "1.016";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/I/IL/ILMARI/Catalyst-Authentication-Store-LDAP-1.016.tar.gz";
> +      sha256 = "0cm399vxqqf05cjgs1j5v3sk4qc6nmws5nfhf52qvpbwc4m82mq8";
> +    };
> +    propagatedBuildInputs = [ NetLDAP CatalystPluginAuthentication ClassAccessorFast ];
> +    buildInputs = [ TestMore TestMockObject TestException NetLDAPServerTest ];

```suggestion
    buildInputs = [ TestMockObject TestException NetLDAPServerTest ];
```

`NetLDAPServerTest` includes `TestMore`
