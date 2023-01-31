From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `mpy-utils`: Init at 0.1.13
Date: Tue, 31 Jan 2023 08:26:19 +0000
Message-ID: <213165.rc1091590215@nixpkgs.nixlore.dev>
In-Reply-To: <213165.patch.7cf9c5dde583@nixpkgs.nixlore.dev>
References: <213165@nixpkgs.nixlore.dev> <213165.patch.7cf9c5dde583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213165#discussion_r1091590215
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1469,6 +1469,10 @@ with pkgs;
>  
>    mprocs = callPackage ../tools/misc/mprocs { };
>  
> +  mpy-utils = callPackage ../tools/misc/mpy-utils {
> +    inherit (python3Packages) buildPythonApplication;
> +  };

Remove the inherit and either use `python3Packages.callPackage` or get `buildPythonApplication` from `python3.pkgs`
