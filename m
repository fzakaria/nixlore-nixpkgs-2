From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Fri, 03 Jul 2020 15:28:36 +0000
Message-ID: <92078.rc449634752@nixpkgs.nixlore.dev>
In-Reply-To: <92078.patch.bccf21e040e5@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev> <92078.patch.bccf21e040e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#discussion_r449634752
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/hepmc3/default.nix b/pkgs/development/libraries/physics/hepmc3/default.nix
> @@ -31,6 +33,12 @@ stdenv.mkDerivation rec {
>        --replace 'readlink' '${coreutils}/bin/readlink'
>    '';
>  
> +  doInstallCheck = withPython;
> +  # prevent nix from trying to dereference a null python
> +  installCheckPhase = stdenv.lib.optionalString withPython ''
> +    PYTHONPATH=${placeholder "out"}/${python.sitePackages} python -c 'import pyHepMC3'

${python.interpreter}
