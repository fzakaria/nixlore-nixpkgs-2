From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: add missing libiconv build dependency on darwin
Date: Wed, 19 May 2021 18:19:46 +0000
Message-ID: <123706.rc635481082@nixpkgs.nixlore.dev>
In-Reply-To: <123706.rc635465875@nixpkgs.nixlore.dev>
References: <123706@nixpkgs.nixlore.dev> <123706.rc635465875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123706#discussion_r635481082
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1590,7 +1590,9 @@ in {
>  
>    cryptacular = callPackage ../development/python-modules/cryptacular { };
>  
> -  cryptography = callPackage ../development/python-modules/cryptography { };
> +  cryptography = callPackage ../development/python-modules/cryptography {
> +    inherit (pkgs.darwin) libiconv;

Without `pkgs` I get:

```
  1593|   cryptography = callPackage ../development/python-modules/cryptography {
  1594|     inherit (darwin) libiconv;
      |              ^
  1595|   };

undefined variable 'darwin'
```
