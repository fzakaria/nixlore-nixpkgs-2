From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Fri, 01 Jan 2021 04:39:02 +0000
Message-ID: <107845.rc550730127@nixpkgs.nixlore.dev>
In-Reply-To: <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r550730127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4321,6 +4321,12 @@ in {
>  
>    openapi-spec-validator = callPackage ../development/python-modules/openapi-spec-validator { };
>  
> +  openbabel-bindings = callPackage ../development/python-modules/openbabel-bindings
> +    {
> +      openbabel = (callPackage ../development/libraries/openbabel
> +        {python = self.python;});
> +    };

```suggestion
  openbabel-bindings = callPackage ../development/python-modules/openbabel-bindings {
      openbabel = (callPackage ../development/libraries/openbabel { python = self.python; });
    };
```
