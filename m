From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: add missing libiconv build dependency on darwin
Date: Wed, 19 May 2021 17:56:50 +0000
Message-ID: <123706.rc635465875@nixpkgs.nixlore.dev>
In-Reply-To: <123706.patch.77fa99e5b3df@nixpkgs.nixlore.dev>
References: <123706@nixpkgs.nixlore.dev> <123706.patch.77fa99e5b3df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123706#discussion_r635465875
X-GitHub-Login: primeos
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

```suggestion
    inherit (darwin) libiconv;
```

Nitpick: `pkgs.` shouldn't be required here (or is it relevant for something?).
You can also `inherit (darwin.apple_sdk.frameworks) Security` for consistency, if you want / don't mind.

Anyway, LGTM, thanks!
(I cannot test/verify Darwin changes but CI should.)
