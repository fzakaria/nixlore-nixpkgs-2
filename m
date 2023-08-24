From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.paddleocr: init at 2.7.0.1
Date: Thu, 24 Aug 2023 21:38:42 +0000
Message-ID: <251211.rc1304896564@nixpkgs.nixlore.dev>
In-Reply-To: <251211.patch.61947dc211f0@nixpkgs.nixlore.dev>
References: <251211@nixpkgs.nixlore.dev> <251211.patch.61947dc211f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251211#discussion_r1304896564
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +let
> +  version = "2.7.0.1";
> +in
> +buildPythonPackage {
> +  pname = "paddleocr";
> +  inherit version;
> +  format = "setuptools";
> +

```suggestion
buildPythonPackage rec {
  pname = "paddleocr";
  version = "2.7.0.1";
  format = "setuptools";
```

This can be simplified by using a[ `rec` expression to allow self-referencing](https://nixos.wiki/wiki/Overview_of_the_Nix_Language#rec_statement).
What do you think?
