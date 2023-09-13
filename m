From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Wed, 13 Sep 2023 22:36:13 +0000
Message-ID: <249259.rc1325140855@nixpkgs.nixlore.dev>
In-Reply-To: <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1325140855
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -335,7 +367,6 @@ in buildPythonPackage rec {
>  
>    checkPhase = with lib.versions; with lib.strings; concatStringsSep " " [
>      "runHook preCheck"
> -    cudaStubEnv

Hm. Why does it need the LD_LIBRARY_PATH anymore?
