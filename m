From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic: speed up build
Date: Thu, 21 Apr 2022 14:51:04 +0000
Message-ID: <169569.rc855275075@nixpkgs.nixlore.dev>
In-Reply-To: <169569.patch.aaf2a1751fa7@nixpkgs.nixlore.dev>
References: <169569@nixpkgs.nixlore.dev> <169569.patch.aaf2a1751fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169569#discussion_r855275075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -43,6 +43,8 @@ buildPythonPackage rec {
>      export HOME=$(mktemp -d)
>    '';
>  
> +  setupPyBuildFlags = [ "--parallel" "$NIX_BUILD_CORES" ];

Is this something cython specific? You we generalize this and do a similar hook we did for pytest-xdist?
