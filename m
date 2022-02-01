From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule packages: update vendorSha256
Date: Tue, 01 Feb 2022 08:43:30 +0000
Message-ID: <157599.rc796370545@nixpkgs.nixlore.dev>
In-Reply-To: <157599.patch.3c360b33cb68@nixpkgs.nixlore.dev>
References: <157599@nixpkgs.nixlore.dev> <157599.patch.3c360b33cb68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157599#discussion_r796370545
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9613,7 +9617,9 @@ with pkgs;
>  
>    skim = callPackage ../tools/misc/skim { };
>  
> -  seaweedfs = callPackage ../applications/networking/seaweedfs { };
> +  seaweedfs = callPackage ../applications/networking/seaweedfs {
> +    buildGoModule = buildGo117Module;

Ok, so this is preparation for moving to Go 1.17 as the default. :+1:
