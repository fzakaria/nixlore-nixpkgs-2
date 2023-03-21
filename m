From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Tue, 21 Mar 2023 09:25:35 +0000
Message-ID: <219815.rc1143088508@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1141160585@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1141160585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1143088508
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,92 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pytest
> +, pythonOlder
> +, cudaSupport ? false
> +, cudatoolkit

also. with following nix-shell, the torchvision now fails to build with cuda on latest master @ConnorBaker. i assume gcc 12.2 is from stdenv
```
with import ../nixpkgs {
  config.allowUnfree = true;
 };
let
  mypthon =
    let
      packageOverrides = self: super: {
        # packagesOverride, will affect all packages that uses the resulted packages as deps
        torch = super.torch.override{ magma = magma-cuda; cudaSupport = true; };
        # opencv4 = super.opencv4.override {
        #   enableBlas = false;
        # };
      };
    in
    python3.override { inherit packageOverrides; self = mypthon; };
in
let
  pythonEnv = mypthon.withPackages (ps: with ps; [ torchvision ]);
in
mkShell {
  packages = [ pythonEnv  ];
}
    


 raise RuntimeError(
RuntimeError: The current installed version of g++ (12.2.0) is greater than the maximum required version by CUDA 11.7 (11.5.0). Please make sure to use an adequate version of g++ (>=6.0.0, <=11.5.0).
/nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
        
```
