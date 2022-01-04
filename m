From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] many python3Packages unbreak build on python 3.10
Date: Tue, 04 Jan 2022 21:22:42 +0000
Message-ID: <153432.rc778397132@nixpkgs.nixlore.dev>
In-Reply-To: <153432.patch.deb41aa90e79@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev> <153432.patch.deb41aa90e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432#discussion_r778397132
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/html5lib/default.nix b/pkgs/development/python-modules/html5lib/default.nix
> @@ -17,6 +18,13 @@ buildPythonPackage rec {
>      sha256 = "b2e5b40261e20f354d198eae92afc10d750afb487ed5e50f9c4eaf07c184146f";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/html5lib/html5lib-python/commit/2c19b9899ab3a3e8bd0ca35e5d78544334204169.patch";

```suggestion
      name = "pytest-6-compat.patch";
      url = "https://github.com/html5lib/html5lib-python/commit/2c19b9899ab3a3e8bd0ca35e5d78544334204169.patch";
```
