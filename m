From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tremc: fix crash with python 3.9
Date: Wed, 08 Sep 2021 14:51:56 +0000
Message-ID: <137107.rc704498361@nixpkgs.nixlore.dev>
In-Reply-To: <137107.patch.bcd9ee5925ed@nixpkgs.nixlore.dev>
References: <137107@nixpkgs.nixlore.dev> <137107.patch.bcd9ee5925ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137107#discussion_r704498361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
> @@ -21,6 +21,15 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "1fqspp2ckafplahgba54xmx0sjidx1pdzyjaqjhz0ivh98dkx2n5";
>    };
>  
> +  patches = [
> +    # Remove when version >0.9.2 is released
> +    (fetchpatch {
> +      url = "https://github.com/tremc/tremc/pull/61/commits/bdffff2bd76186a4e3488b83f719fc7f7e3362b6.patch";

```suggestion
      url = "https://github.com/tremc/tremc/commit/bdffff2bd76186a4e3488b83f719fc7f7e3362b6.patch";
```
