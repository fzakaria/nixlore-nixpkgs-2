From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythia: 8.244 -> 8.303
Date: Thu, 08 Oct 2020 05:22:58 +0000
Message-ID: <99993.rc501454968@nixpkgs.nixlore.dev>
In-Reply-To: <99993.patch.72e7d87b01d5@nixpkgs.nixlore.dev>
References: <99993@nixpkgs.nixlore.dev> <99993.patch.72e7d87b01d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99993#discussion_r501454968
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26755,7 +26755,9 @@ in
>  
>    nlojet = callPackage ../development/libraries/physics/nlojet { };
>  
> -  pythia = callPackage ../development/libraries/physics/pythia { };
> +  pythia = callPackage ../development/libraries/physics/pythia {
> +    hepmc = hepmc2;

Why do you lock ``hepmc = hepmc2`` if ``pythia`` seems to support ``hepmc3`` (i.e. has configure flags for hepmc3)?
