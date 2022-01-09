From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform, terraform-providers: updates, switch to go_1_17
Date: Sun, 09 Jan 2022 15:14:04 +0000
Message-ID: <154111.rc780794050@nixpkgs.nixlore.dev>
In-Reply-To: <154111.patch.7eb69750748c@nixpkgs.nixlore.dev>
References: <154111@nixpkgs.nixlore.dev> <154111.patch.7eb69750748c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154111#discussion_r780794050
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33473,7 +33473,9 @@ with pkgs;
>  
>    termpdfpy = python3Packages.callPackage ../applications/misc/termpdf.py {};
>  
> -  inherit (callPackage ../applications/networking/cluster/terraform { })
> +  inherit (callPackage ../applications/networking/cluster/terraform {
> +    buildGoModule = buildGo117Module;

Do you know why 117 is not the default?
