From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Fri, 06 Oct 2023 06:53:33 +0000
Message-ID: <259068.rc1348314833@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1347720436@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1347720436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1348314833
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13923,7 +13924,9 @@ self: super: with self; {
>  
>    torchvision = callPackage ../development/python-modules/torchvision { };
>  
> -  torchvision-bin = callPackage ../development/python-modules/torchvision/bin.nix { };
> +  torchvision-bin = callPackage ../development/python-modules/torchvision/bin.nix {
> +    cudaPackages = pkgs.cudaPackages_12;

No, torchvision now needs cudart 12. This is why I have added this line.
