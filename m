From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.XMLLibXML 2.0206 -> 2.0207
Date: Fri, 18 Feb 2022 16:20:35 +0000
Message-ID: <160598.rc810148920@nixpkgs.nixlore.dev>
In-Reply-To: <160598.patch.3ac22f7f4038@nixpkgs.nixlore.dev>
References: <160598@nixpkgs.nixlore.dev> <160598.patch.3ac22f7f4038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160598#discussion_r810148920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -24876,14 +24876,14 @@ let
> [...]
> -      sha256 = "068nhmld1031grgi4qm7k5niwxlbn6qd08zf6g1gj4c7qfas62q1";
> +      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/XML-LibXML-2.0207.tar.gz";
> +      sha256 = "sha256-kDQ2yYWYdb71WTJDquhc7TKa0PtLV7v0WXXjJUfFDBU=";
>      };
>      SKIP_SAX_INSTALL = 1;
>      buildInputs = [ AlienBuild AlienLibxml2 ]
> -      ++ lib.optional stdenv.isDarwin pkgs.libiconv;
> +      ++ lib.optional stdenv.isDarwin pkgs.libiconv ++ lib.optional stdenv.isDarwin pkgs.zlib ;

```suggestion
      ++ lib.optionals stdenv.isDarwin with pkgs; [ libiconv zlib ];
```
