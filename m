From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Sat, 22 Apr 2023 14:18:18 +0000
Message-ID: <227420.rc1174421659@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.b5a3a12884b5@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.b5a3a12884b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1174421659
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -45,21 +67,21 @@ in buildPythonPackage {
> [...]
> -  in ''
> -    find $out/${python.sitePackages}/torch/lib -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
> -      echo "setting rpath for $lib..."
> -      patchelf --set-rpath "${rpath}:$out/${python.sitePackages}/torch/lib" "$lib"
> -      addOpenGLRunpath "$lib"
> -    done
> +  postFixup = ''
> +    addAutoPatchelfSearchPath "$out/${python.sitePackages}/torch/lib"

It seems that this takes priority over `cuda_cudart`, thus we're losing the `libnvrtc-builtins.so` fix.

I suggest we:

- `rm $out/${python.sitePackages}/lib/libnvrc*`
- cherry-pick https://github.com/SomeoneSerge/nixpkgs/commit/f55d2a112dc33855bad42980bf93d684505cbe6d so that we don't have to wait for [staging](https://nixpk.gs/pr-tracker.html?pr=226038)
