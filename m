From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Mon, 06 Sep 2021 15:48:50 +0000
Message-ID: <136897.rc702986122@nixpkgs.nixlore.dev>
In-Reply-To: <136897.patch.bc4d8649d9de@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev> <136897.patch.bc4d8649d9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#discussion_r702986122
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31428,6 +31428,10 @@ with pkgs;
>  
>    cups-bjnp = callPackage ../misc/cups/drivers/cups-bjnp { };
>  
> +  cups-brother-dcp9020cdw-driver = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).driver;
> +
> +  cups-brother-dcp9020cdw-cups = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).cupswrapper;

```suggestion
  dcp9020cdwlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).driver;

  dcp9020cdw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).cupswrapper;
```
looking at other packages it seems that the cupswrapper doesn't need pkgsi686Linux.callPackage
