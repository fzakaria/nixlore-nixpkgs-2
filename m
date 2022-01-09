From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform, terraform-providers: updates, switch to go_1_17
Date: Sun, 09 Jan 2022 21:38:17 +0000
Message-ID: <154111.rc780834884@nixpkgs.nixlore.dev>
In-Reply-To: <154111.rc780794050@nixpkgs.nixlore.dev>
References: <154111@nixpkgs.nixlore.dev> <154111.rc780794050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154111#discussion_r780834884
X-GitHub-Login: zowoq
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

The `1.17` update is more complex than usual, it has a breaking change with how it handles `vendor` directories.

We need to verify the `vendorSha256` FOD hashes and update them if required.

Rather than trying to push through one large `1.16 -> 1.17` PR which may have hundreds of `vendorSha256` changes I'm planning to do it in smaller batches and then drop the overrides after we've changed the default.
