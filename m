From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: init at 4.8.3
Date: Fri, 12 May 2023 13:06:44 +0000
Message-ID: <230596.rc1192348303@nixpkgs.nixlore.dev>
In-Reply-To: <230596.patch.e17a9b76d749@nixpkgs.nixlore.dev>
References: <230596@nixpkgs.nixlore.dev> <230596.patch.e17a9b76d749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230596#discussion_r1192348303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-/BPkZ/EtB8J3s72G8ADSZHrKFi5PRNexWsboNmM+QwA=";
> +  };
> +
> +  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
> +  propagatedBuildInputs = [ bitstring cachetools cffi deprecation matplotlib numpy scipy screed ];

```suggestion
  nativeBuildInputs = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
  ];

  buildInputs = [ iconv ];

  propagatedBuildInputs = [
    bitstring
    cachetools
    cffi
    deprecation
    matplotlib
    numpy
    scipy
    screed
  ];
```
we normally format things like this in python packages to increase readability. Also iconv should fix the darwin compile error. On linux it is null.
