From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BioDBHTS : init 3.01
Date: Mon, 10 Oct 2022 23:07:59 +0000
Message-ID: <186459.rc991692933@nixpkgs.nixlore.dev>
In-Reply-To: <186459.patch.5a7558f2b034@nixpkgs.nixlore.dev>
References: <186459@nixpkgs.nixlore.dev> <186459.patch.5a7558f2b034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186459#discussion_r991692933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1521,6 +1521,28 @@ let
> [...]
> +      ''
> +  sed -i 's/Wl,-rpath,/rpath=/' Build.PL
> +  export HTSLIB_DIR=$htslibStore
> +  '';
> +    meta = {
> +      description = "Perl interface to HTS library for DNA sequencing";
> +      license = lib.licenses.asl20;
> +    };

```suggestion
    htslibStore = toString pkgs.;

    postPatch = ''
      # -Wl,-rpath not recognized : replaced by -rpath=
      sed -i 's/Wl,-rpath,/rpath=/' Build.PL
    '';
      
    preBuild = ''
      export HTSLIB_DIR=${htslib}
    '';

    meta = {
      description = "Perl interface to HTS library for DNA sequencing";
      license = lib.licenses.asl20;
    };
```
