From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.w3lib: Fix build failure with Python 3.8.8
Date: Tue, 02 Mar 2021 16:08:51 +0000
Message-ID: <114778.rc585698628@nixpkgs.nixlore.dev>
In-Reply-To: <114778.patch.9e18a6780f6a@nixpkgs.nixlore.dev>
References: <114778@nixpkgs.nixlore.dev> <114778.patch.9e18a6780f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114778#discussion_r585698628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/w3lib/default.nix b/pkgs/development/python-modules/w3lib/default.nix
> @@ -14,6 +15,15 @@ buildPythonPackage rec {
>      sha256 = "1pv02lvvmgz2qb61vz1jkjc04fgm4hpfvaj5zm4i3mjp64hd1mha";
>    };
>  
> +  patches = [
> +    # Remove test broken by Python CVE-2021-23336 fix
> +    (fetchpatch {
> +      url =
> +        "https://github.com/scrapy/w3lib/pull/165/commits/78054f19bfe20555792b0f336b423921fe88b994.patch";

```suggestion
      url = "https://github.com/scrapy/w3lib/pull/165/commits/78054f19bfe20555792b0f336b423921fe88b994.patch";
```
