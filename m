From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Mon, 06 Sep 2021 13:27:07 +0000
Message-ID: <136897.rc702901728@nixpkgs.nixlore.dev>
In-Reply-To: <136897.patch.bc4d8649d9de@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev> <136897.patch.bc4d8649d9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#discussion_r702901728
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31428,6 +31428,8 @@ with pkgs;
>  
>    cups-bjnp = callPackage ../misc/cups/drivers/cups-bjnp { };
>  
> +  cups-brother-dcp9020cdw = pkgsi686Linux.callPackage ../misc/cups/drivers/brother-dcp9020cdw { };

As we already have a [`pkgs/misc/cups/drivers/brother/`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/misc/cups/drivers/brother) folder, will be nice to create a `dcp9020cdw/` folder in it and put the `default.nix` file inside, it is also okay to put the file in `pkgs/misc/cups/drivers/dcp9020cdw/` like some existing packages. However the path here will needs update otherwise we will not able to build this, you may test by running `nix-build -A cups-brother-dcp9020cdw` at the root of the repository.
