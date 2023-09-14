From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.markdown2: 2.4.8 -> 2.4.10
Date: Thu, 14 Sep 2023 01:07:32 +0000
Message-ID: <254936.rc1325220396@nixpkgs.nixlore.dev>
In-Reply-To: <254936.patch.898a9ba64db9@nixpkgs.nixlore.dev>
References: <254936@nixpkgs.nixlore.dev> <254936.patch.898a9ba64db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254936#discussion_r1325220396
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown2/default.nix b/pkgs/development/python-modules/markdown2/default.nix
> @@ -29,6 +33,16 @@ buildPythonPackage rec {
> [...]
> +  passthru.optional-dependencies = {
> +    code_syntax_highlighting = [
> +      pygments
> +    ];
> +    wavedrom = [
> +      wavedrom
> +    ];
> +    all = [ pygments wavedrom ];

```suggestion
    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") passthru.optional-dependencies))
```
