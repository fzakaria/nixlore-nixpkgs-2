From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 17:08:52 +0000
Message-ID: <223664.rc1157540298@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1157495499@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1157495499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157540298
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -121,8 +122,8 @@ backendStdenv.mkDerivation rec {
>      (placeholder "lib")
>      (placeholder "out")
>      "${placeholder "out"}/nvvm"
> -    # Is it not handled by autoPatchelf automatically?
> -    "${lib.getLib backendStdenv.cc.cc}/lib64"
> +    # NOTE: use the same libstdc++ as the rest of nixpkgs, not from backendStdenv
> +    "${lib.getLib stdenv.cc.cc}/lib64"

Using `backendStdenv` results in linking against the new libstdc++ as long as no one tries to manually add some `cc.cc.lib` into `buildInputs` or otherwise override anything. However, `backendStdenv.cc.cc.lib` is still an "output" of the `cc.cc` derivation, and `backendStdenv.cc.cc` is gcc11...

I'm sorry I don't know how to make this cleaner at the moment, but for things at least to work we need to explicitly link normal stdenv's libstdc++

_also it's time to ditch `cudaPackages.cudatoolkit`_
