From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Thu, 02 Mar 2023 12:49:22 +0000
Message-ID: <218265.rc1123047512@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123047512
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -432,6 +456,11 @@ let
>  
>  in buildPythonPackage {
>    inherit version pname;
> +
> +  # By default we expect this to be a no-op.
> +  # For CUDA and Darwin builds this enforces a compatible toolchain.
> +  inherit stdenv;

Unintended change: Darwin used to only override buildBazelPackage, not buildPythonPackage. The new comment is probably misleading
