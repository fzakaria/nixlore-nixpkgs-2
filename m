From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pbkdf: 1.1.0 -> 1.2.0
Date: Fri, 08 Jul 2022 15:30:47 +0000
Message-ID: <180725.rc916928970@nixpkgs.nixlore.dev>
In-Reply-To: <180725.patch.f8f1501120ee@nixpkgs.nixlore.dev>
References: <180725@nixpkgs.nixlore.dev> <180725.patch.f8f1501120ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180725#discussion_r916928970
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pbkdf/default.nix b/pkgs/development/ocaml-modules/pbkdf/default.nix
> @@ -12,12 +12,13 @@ buildDunePackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "abeaumont";
> -    repo = "ocaml-pbkdf";
> +    repo = "ocaml-${pname}";
>      rev = version;
>      sha256 = "sha256-dGi4Vw+7VBpK/NpJ6zdpogm+E6G/oJovXCksJBSmqjI=";
>    };

```suggestion
  src = fetchzip {
    url = "https://github.com/abeaumont/ocaml-pbkdf/releases/download/${version}/pbkdf-${version}.tbz";
    sha256 = "sha256-2WdCwqXEE9hMPk71j0tNa2j6jsn++Z8yU7g1GBOlPmA=";
  };
```
To fix version issue in META file.
