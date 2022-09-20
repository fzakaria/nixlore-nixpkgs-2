From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Tue, 20 Sep 2022 09:26:07 +0000
Message-ID: <186697.rc975107345@nixpkgs.nixlore.dev>
In-Reply-To: <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r975107345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +        --prefix QUARTO_PANDOC : ${lib.makeBinPath [ pandoc ]}/pandoc \
> +        --prefix QUARTO_ESBUILD : ${lib.makeBinPath [ esbuild ]}/esbuild \
> +        --prefix QUARTO_DART_SASS : ${lib.makeBinPath [ nodePackages.sass ]}/sass \
> +        --prefix QUARTO_R : ${lib.makeBinPath [ (rWrapper.override { packages = [ rPackages.rmarkdown ]; }) ]}/R \
> +        --prefix QUARTO_PYTHON : ${lib.makeBinPath [ (python3.withPackages (ps: with ps; with python3Packages; [
> +                                                                                                                 jupyter
> +                                                                                                                 ipython
> +                                                                                                               ])) ]}/python3

```suggestion
    wrapProgram $out/bin/quarto \
      --prefix PATH : ${lib.makeBinPath [ deno ]} \
      --prefix QUARTO_PANDOC : ${pandoc}/bin/pandoc \
      --prefix QUARTO_ESBUILD : ${esbuild}/bin/esbuild \
      --prefix QUARTO_DART_SASS : ${nodePackages.sass}/bin/sass \
      --prefix QUARTO_R : ${rWrapper.override { packages = [ rPackages.rmarkdown] }}/bin/R \
      --prefix QUARTO_PYTHON : ${python3.withPackages (ps: with ps; [ jupyter ipython ])}/bin/python3
```
makeBinPath is supposed to be used to build PATH like strings for multiple packages.
