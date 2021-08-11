From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 11:14:10 +0000
Message-ID: <133482.rc686731794@nixpkgs.nixlore.dev>
In-Reply-To: <133482.patch.94a5b4ecf73c@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev> <133482.patch.94a5b4ecf73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#discussion_r686731794
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9416,6 +9445,20 @@ let
> [...]
> +  HashSharedMem = buildPerlModule {
> +    pname = "Hash-SharedMem";
> +    version = "0.005";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/Z/ZE/ZEFRAM/Hash-SharedMem-0.005.tar.gz";
> +      sha256 = "324776808602f7bdc44adaa937895365454029a926fa611f321c9bf6b940bb5e";
> +    };
> +    buildInputs = [ ScalarString ];

```suggestion
    buildInputs = [ ScalarString ];
     # perl5.32.1-Hash-SharedMem> t/octet.t .......... 1/756 can't open shared hash /private/tmp/nix-build-perl5.32.1-Hash-SharedMem-0.005.drv-0/rA5cK5erwN/t3foo: Illegal byte sequence at t/octet.t line 695.
      doCheck = !stdenv.isDarwin;
```
