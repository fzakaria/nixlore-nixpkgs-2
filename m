From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-nondeterminism: 1.0.0 -> 1.13.0
Date: Fri, 06 Jan 2023 21:36:23 +0000
Message-ID: <209363.rc1063821935@nixpkgs.nixlore.dev>
In-Reply-To: <209363.patch.d5febb8d7a68@nixpkgs.nixlore.dev>
References: <209363@nixpkgs.nixlore.dev> <209363.patch.d5febb8d7a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209363#discussion_r1063821935
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/strip-nondeterminism/default.nix b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
> @@ -11,30 +20,40 @@ buildPerlPackage rec {
> [...]
> +  strictDeps = true;
>    nativeBuildInputs = lib.optionals stdenv.isDarwin [ shortenPerlShebang ];
> -  buildInputs = [ ArchiveZip ArchiveCpio ];
> -  propagatedNativeBuildInputs = [ file ];
> +  buildInputs = [
> +    ArchiveZip
> +    ArchiveCpio
> +    SubOverride # tests

Should not it be put in `checkInputs` instead?
