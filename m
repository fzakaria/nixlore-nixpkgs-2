From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sanic: 21.3.2 -> 21.3.4; fix tests
Date: Fri, 30 Apr 2021 09:03:02 +0000
Message-ID: <120881.rc623727684@nixpkgs.nixlore.dev>
In-Reply-To: <120881.patch.bd815d212198@nixpkgs.nixlore.dev>
References: <120881@nixpkgs.nixlore.dev> <120881.patch.bd815d212198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120881#discussion_r623727684
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7185,9 +7185,22 @@ in {
>  
>    samsungtvws = callPackage ../development/python-modules/samsungtvws { };
>  
> +  sanic = callPackage ../development/python-modules/sanic {
> +    # pytest-sanic is doing ok for the sole purpose of testing Sanic.
> +    pytest-sanic = self.pytest-sanic.overridePythonAttrs (oldAttrs: {
> +      doCheck = false;
> +      meta = oldAttrs.meta // { broken = false; };

```suggestion
      meta.broken = false;
```
