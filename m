From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.SubStrictDecl: init at 0.005
Date: Wed, 27 Apr 2022 13:18:39 +0000
Message-ID: <170416.rc859790072@nixpkgs.nixlore.dev>
In-Reply-To: <170416.patch.54765710b2e3@nixpkgs.nixlore.dev>
References: <170416@nixpkgs.nixlore.dev> <170416.patch.54765710b2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170416#discussion_r859790072
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -20559,6 +20572,20 @@ let
> [...]
> +    pname = "Sub-StrictDecl";
> +    version = "0.005";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/Z/ZE/ZEFRAM/Sub-StrictDecl-0.005.tar.gz";
> +      sha256 = "sha256-oSfa52RcGpVwzZopcMbcST1SL/BzGKNKOeQJCY9pESU=";
> +    };
> +    buildInputs = [ LexicalSealRequireHints ];
> +    meta = {

I think we need this `perlPreHook` to fix build on Darwin (and perhaps elsewhere:)

```suggestion
    perlPreHook = lib.optionalString stdenv.isDarwin "export LD=$CC";
    meta = {
```
