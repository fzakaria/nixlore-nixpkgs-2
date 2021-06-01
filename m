From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd 2.095.1 -> 2.096.1
Date: Tue, 01 Jun 2021 14:45:57 +0000
Message-ID: <124758.rc643171997@nixpkgs.nixlore.dev>
In-Reply-To: <124758.patch.d7d8972abd1a@nixpkgs.nixlore.dev>
References: <124758@nixpkgs.nixlore.dev> <124758.patch.d7d8972abd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124758#discussion_r643171997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/sourcebuild.nix b/pkgs/development/compilers/dmd/sourcebuild.nix
> @@ -0,0 +1,173 @@
> [...]
> +  dmdConfFile = writeTextFile {
> +      name = "dmd.conf";
> +      text = (lib.generators.toINI {} {
> +        Environment = {
> +          DFLAGS = ''-I@out@/include/dmd -L-L@out@/lib -fPIC ${lib.optionalString (!targetPackages.stdenv.cc.isClang) "-L--export-dynamic"}'';
> +        };
> +      });
> +  };

4 spaces intendation does not follow our editorconfig. Please format it with nixpkgs-fmt.
