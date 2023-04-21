From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Fri, 21 Apr 2023 16:45:15 +0000
Message-ID: <227420.rc1173978488@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.b5a3a12884b5@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.b5a3a12884b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1173978488
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -55,6 +67,13 @@ in buildPythonPackage {
> [...]
>      rpath = lib.makeLibraryPath [ stdenv.cc.cc.lib ];
>    in ''
> +    pushd $out/${python.sitePackages}/torch/lib
> +      LIBNVRTC=`ls libnvrtc-* |grep -v libnvrtc-builtins`
> +      if [ ! -z "$LIBNVRTC" ] ; then
> +        ln -s "$LIBNVRTC" libnvrtc.so
> +      fi
> +    popd

Maybe we remove this altogether and instead use `autoPatchelf` with `cuda_nvrtc` in `buildInputs`. The libnvrtc-builtins won't be an issue once https://nixpk.gs/pr-tracker.html?pr=226038 reaches master
