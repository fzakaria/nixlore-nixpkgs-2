From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Sat, 22 Aug 2020 03:33:26 +0000
Message-ID: <95824.rc475040504@nixpkgs.nixlore.dev>
In-Reply-To: <95824.patch.9cd240c14a57@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev> <95824.patch.9cd240c14a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#discussion_r475040504
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
> @@ -10,20 +10,14 @@ let
>    mpi = hdf5.mpi;
>    mpiSupport = hdf5.mpiSupport;
>  in buildPythonPackage rec {
> -  version = "2.9.0";
> +  version = "2.10.0";
>    pname = "h5py";

h5py doesn't seem to be compatible with the older version of numpy available for python2
```suggestion
  pname = "h5py";
  disabled = isPy27;
```
