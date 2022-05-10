From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydyf: fix failing tests
Date: Tue, 10 May 2022 10:22:53 +0000
Message-ID: <172295.rc869072051@nixpkgs.nixlore.dev>
In-Reply-To: <172295.patch.3120f41ddd58@nixpkgs.nixlore.dev>
References: <172295@nixpkgs.nixlore.dev> <172295.patch.3120f41ddd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172295#discussion_r869072051
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydyf/default.nix b/pkgs/development/python-modules/pydyf/default.nix
> @@ -19,6 +20,15 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # Fix tests for Ghostscript 9.56
> +    # Remove after v0.1.3 has been released
> +    (fetchpatch {
> +      url = "https://github.com/CourtBouillon/pydyf/commit/d4c34823f1d15368753c9c26f7acc7a24fc2d979.patch";
> +      sha256 = "sha256-Fx5I/8nRG6ULWiTV12WLeiJp9XPLm2E2QiNLy86MJB4=";

```
error: hash mismatch in fixed-output derivation '/nix/store/kmkbv2mzzwnr6ryjh7mhrvb9f0ivqahv-d4c34823f1d15368753c9c26f7acc7a24fc2d979.patch.drv':
         specified: sha256-Fx5I/8nRG6ULWiTV12WLeiJp9XPLm2E2QiNLy86MJB4=
            got:    sha256-2hHZW/q5CbStbpSJYbm3b23qKXANEb5jbPGQ83uHC+Q=
```
