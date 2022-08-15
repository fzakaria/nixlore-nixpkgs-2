From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nbconvert: use mistune 2.x
Date: Mon, 15 Aug 2022 23:22:56 +0000
Message-ID: <186804.rc946216668@nixpkgs.nixlore.dev>
In-Reply-To: <186804.patch.8d05ef51d11d@nixpkgs.nixlore.dev>
References: <186804@nixpkgs.nixlore.dev> <186804.patch.8d05ef51d11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186804#discussion_r946216668
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -30,10 +31,21 @@ buildPythonPackage rec {
>    # various exporter templates
>    patches = [
>      ./templates.patch
> +
> +    # Use mistune 2.x
> +    (fetchpatch {
> +      url = "https://github.com/jupyter/nbconvert/commit/e870d9a4a61432a65bee5466c5fa80c9ee28966e.patch";

```suggestion
      name = "mistune-2.x-support.patch";
      url = "https://github.com/jupyter/nbconvert/commit/e870d9a4a61432a65bee5466c5fa80c9ee28966e.patch";
```
