From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pandas: 1.5.3 -> 2.0.3
Date: Wed, 07 Jun 2023 19:46:49 +0000
Message-ID: <225662.rc1222082316@nixpkgs.nixlore.dev>
In-Reply-To: <225662.patch.d1b784a32f87@nixpkgs.nixlore.dev>
References: <225662@nixpkgs.nixlore.dev> <225662.patch.d1b784a32f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225662#discussion_r1222082316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -2,115 +2,221 @@
> [...]
>  
> -  doCheck = !stdenv.isAarch32 && !stdenv.isAarch64; # upstream doesn't test this architecture
> +  nativeCheckInputs = let
> +    # hypothesis indirectly depends on pandas to build its documentation
> +    hypothesis' = hypothesis.override { enableDocumentation = false; };
> +  in [
> +    glibcLocales
> +    hypothesis'

```suggestion
  nativeCheckInputs = [
    glibcLocales
    hypothesis
```
Since #233447 it should no longer directly
