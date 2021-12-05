From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gay: init at 1.2.8
Date: Sun, 05 Dec 2021 05:08:41 +0000
Message-ID: <134375.rc762511504@nixpkgs.nixlore.dev>
In-Reply-To: <134375.patch.2fb830b80147@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev> <134375.patch.2fb830b80147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375#discussion_r762511504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1546,8 +1546,16 @@ with pkgs;
> [...]
> +    inherit (python3Packages) buildPythonPackage fetchPypi;
> +  };
> +
>    genann = callPackage ../development/libraries/genann { };
>  
> +  gay = callPackage ../tools/misc/gay {
> +    inherit (python3Packages) buildPythonPackage fetchPypi;
> +  };

This is duplicated and also it is easier to use python3Packages.buildPythonPackage in the file itself.
