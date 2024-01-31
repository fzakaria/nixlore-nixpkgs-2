From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musl: 1.2.3 -> 1.2.5
Date: Wed, 31 Jan 2024 10:35:20 +0000
Message-ID: <229439.rc1472628382@nixpkgs.nixlore.dev>
In-Reply-To: <229439.patch.697ece4455a5@nixpkgs.nixlore.dev>
References: <229439@nixpkgs.nixlore.dev> <229439.patch.697ece4455a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229439#discussion_r1472628382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtasn1/default.nix b/pkgs/development/libraries/libtasn1/default.nix
> @@ -20,14 +20,6 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-FhPwrBz0hNbsDOO4wG1WJjzHJC8cI7MNgtI940WmP3o=";
>    };
>  
> -  # Patch borrowed from alpine to work around a specific test failure with musl libc
> -  # Upstream is patching this test in their own CI because that CI is using alpine and thus musl
> -  # https://github.com/gnutls/libtasn1/commit/06e7433c4e587e2ba6df521264138585a63d07c7#diff-037ea159eb0a7cb0ac23b851e66bee30fb838ee8d0d99fa331a1ba65283d37f7R293
> -  patches = lib.optional stdenv.hostPlatform.isMusl (fetchpatch {

We can drop fetchpatch in line 4
