From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Sun, 13 Nov 2022 10:18:14 +0000
Message-ID: <200757.rc1020876973@nixpkgs.nixlore.dev>
In-Reply-To: <200757.patch.fded5825fde7@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev> <200757.patch.fded5825fde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#discussion_r1020876973
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocm-opencl-icd/default.nix b/pkgs/development/libraries/rocm-opencl-icd/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>      echo "${rocm-opencl-runtime}/lib/libamdocl64.so" > $out/etc/OpenCL/vendors/amdocl64.icd
>    '';
>  
> +  passthru.tests = { inherit (nixosTests) rocm-opencl; };

I could imagine a new attribute called `impureTests`

This attribute would return scripts that can be run outside of the nix sandbox. They could be executed like this: 

```
$(nix-build -A rocm-opencl-icd.impureTests.rocm-opencl)
```
