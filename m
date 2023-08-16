From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.certbot-dns-*: ignore warning in setuptools 67.5.0+
Date: Wed, 16 Aug 2023 07:01:33 +0000
Message-ID: <248840.rc1295461700@nixpkgs.nixlore.dev>
In-Reply-To: <248840.patch.ddc9ca910cb9@nixpkgs.nixlore.dev>
References: <248840@nixpkgs.nixlore.dev> <248840.patch.ddc9ca910cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248840#discussion_r1295461700
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot-dns-google/default.nix b/pkgs/development/python-modules/certbot-dns-google/default.nix
> @@ -24,9 +26,9 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> -  pytestFlagsArray = [ "-o cache_dir=$(mktemp -d)" ];
> -
> -  sourceRoot = "${src.name}/certbot-dns-google";
> +  pytestFlagsArray = [
> +    "-o cache_dir=$(mktemp -d)"

```suggestion
    "-o cache_dir=$(mktemp -d)"
    
    # Monitor https://github.com/certbot/certbot/issues/9606 for a solution
    "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'"
```
Don't we need this change?
