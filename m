From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 0.9.6.0 -> 2021.07.31
Date: Wed, 25 Aug 2021 22:53:00 +0000
Message-ID: <135707.rc696166392@nixpkgs.nixlore.dev>
In-Reply-To: <135707.patch.64058921ab4c@nixpkgs.nixlore.dev>
References: <135707@nixpkgs.nixlore.dev> <135707.patch.64058921ab4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135707#discussion_r696166392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
> @@ -1,36 +1,62 @@
> [...]
> +let
> +  # FStar requires sedlex < 2.4
> +  sedlex-2_3 = ocamlPackages.sedlex_2.overrideAttrs (_: {
> +    name = "sedlex-2.3";
> +    src = fetchFromGitHub {
> +       owner = "ocaml-community";
> +       repo = "sedlex";
> +       rev = "v2.3";

```suggestion
  sedlex-2_3 = ocamlPackages.sedlex_2.overrideAttrs (_: rec {
    name = "sedlex";
    version = "2.3";

    src = fetchFromGitHub {
       owner = "ocaml-community";
       repo = "sedlex";
       rev = "v${version}";
```
