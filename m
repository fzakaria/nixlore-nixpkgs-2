From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sfepy: 2022.1 -> 2022.3
Date: Sun, 18 Dec 2022 23:08:42 +0000
Message-ID: <203386.rc1051682589@nixpkgs.nixlore.dev>
In-Reply-To: <203386.patch.8e00e58c117b@nixpkgs.nixlore.dev>
References: <203386@nixpkgs.nixlore.dev> <203386.patch.8e00e58c117b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203386#discussion_r1051682589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9428,6 +9428,13 @@ self: super: with self; {
>  
>    pyvisa-py = callPackage ../development/python-modules/pyvisa-py { };
>  
> +  pyvista = callPackage ../development/python-modules/pyvista {
> +    vtk = toPythonModule (pkgs.vtk_9.override {

We cannot do this because it will create issues when using together with another vtk package in a python env.
