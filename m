From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.attrs: 20.3.0 -> 21.2.0
Date: Wed, 16 Jun 2021 11:49:05 +0000
Message-ID: <126635.rc652612092@nixpkgs.nixlore.dev>
In-Reply-To: <126635.patch.08d2a673b2c2@nixpkgs.nixlore.dev>
References: <126635@nixpkgs.nixlore.dev> <126635.patch.08d2a673b2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126635#discussion_r652612092
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attrs/default.nix b/pkgs/development/python-modules/attrs/default.nix
> @@ -1,27 +1,36 @@
> [...]
> +    cp -R tests $testout/tests
>    '';
>  
> -  # To prevent infinite recursion with pytest
> +  pythonImportsCheck = [ "attr" ];
> +
> +  # pytest depends on attrs, so we can't do this out-of-the-box.
> +  # Instead, we do this as a passthru.tests test instead.

```suggestion
  # Instead, we do this as a passthru.tests test.
```
