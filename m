From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 3.0.6 -> 3.1.3, python3Packages.thinc: 8.0.3 -> 8.0.10
Date: Thu, 23 Sep 2021 12:35:32 +0000
Message-ID: <139142.rc714750031@nixpkgs.nixlore.dev>
In-Reply-To: <139142.patch.fb78eaf295ed@nixpkgs.nixlore.dev>
References: <139142@nixpkgs.nixlore.dev> <139142.patch.fb78eaf295ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139142#discussion_r714750031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -19,19 +19,24 @@
> [...]
> -    hash = "sha256-w3CnpG0BtYjY1fmdjV42s8usRRJjg1b6Qw9/Urs6iJc=";
> +    sha256 = "07q04k552f8zl989yl9409b2p6mpf93qa5sa3rgqmgp64j6xpr5m";
>    };
>  
> -  buildInputs = [ cython ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
> +  buildInputs = [
> +    cython
> +  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```
