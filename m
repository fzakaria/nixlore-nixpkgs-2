From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: fix webpack loader compatibility
Date: Thu, 30 Dec 2021 13:39:19 +0000
Message-ID: <148477.rc776729736@nixpkgs.nixlore.dev>
In-Reply-To: <148477.patch.34c6467a27f2@nixpkgs.nixlore.dev>
References: <148477@nixpkgs.nixlore.dev> <148477.patch.34c6467a27f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148477#discussion_r776729736
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seahub/default.nix b/pkgs/development/python-modules/seahub/default.nix
> @@ -1,5 +1,15 @@
> [...]
> +    version = "0.7.0";
> +    src = old.src.override {
> +      inherit version;
> +      sha256 = "0izl6bibhz3v538ad5hl13lfr6kvprf62rcl77wq2i5538h8hg3s";
> +    };
> +  });
> +in
>  python3Packages.buildPythonPackage rec {

```suggestion
in python.pkgs.buildPythonPackage rec {
```
