From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayavi: 4.7.1 -> 4.7.2; vtk -> vtk_9
Date: Mon, 18 Jan 2021 16:57:29 +0000
Message-ID: <97602.rc559698770@nixpkgs.nixlore.dev>
In-Reply-To: <97602.rc559542918@nixpkgs.nixlore.dev>
References: <97602@nixpkgs.nixlore.dev> <97602.rc559542918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97602#discussion_r559698770
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7341,10 +7341,10 @@ in {
>  
>    vsts-cd-manager = callPackage ../development/python-modules/vsts-cd-manager { };
>  
> -  vtk = toPythonModule (pkgs.vtk_7.override {
> +  vtk_9 = disabledIf isPy27 (toPythonModule (pkgs.vtk_9.override {

> Please move this into package. disabled = isPy2k.

This is only done with `buildPython*` packages, not other builders. Technically it could be done, but it would force a rebuild for the top-level package.
