From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parquet-tools: init at 0.2.9
Date: Sun, 14 Nov 2021 20:56:48 +0000
Message-ID: <142562.rc748907820@nixpkgs.nixlore.dev>
In-Reply-To: <142562.patch.c63fe7393151@nixpkgs.nixlore.dev>
References: <142562@nixpkgs.nixlore.dev> <142562.patch.c63fe7393151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142562#discussion_r748907820
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5465,6 +5465,8 @@ in {
>  
>    parquet = callPackage ../development/python-modules/parquet { };
>  
> +  parquet-tools = callPackage ../development/python-modules/parquet-tools { };

Sorry for not realizing this earlier, but this piece of software is unlikely to be useful as a library. So it should be using `buildPythonApplication`, the `pythonPackages.parquet-tools` attribute should be removed and the nix file moved out of pkgs/development/python-modules.
