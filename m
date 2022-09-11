From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: init at 0.8.11
Date: Sun, 11 Sep 2022 16:04:09 +0000
Message-ID: <188987.rc967851548@nixpkgs.nixlore.dev>
In-Reply-To: <188987.rc962330378@nixpkgs.nixlore.dev>
References: <188987@nixpkgs.nixlore.dev> <188987.rc962330378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188987#discussion_r967851548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14593,9 +14593,10 @@ with pkgs;
> [...]
>    smlpkg = callPackage ../tools/package-management/smlpkg { };
>  
> -  solc = callPackage ../development/compilers/solc {
> +  inherit (callPackages ../development/compilers/solc {
>      boost = boost172;
> -  };
> +  }) solc_0_8_11 solc_0_8_13;
> +  solc = solc_0_8_13;

Can we happily ignore those pinnings? A specific patch version shouldn't really make a difference. Also if some package needs a specific version we can add it only for that package, to prevent adding to many versions in top-level.
