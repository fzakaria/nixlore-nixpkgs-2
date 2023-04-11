From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 11 Apr 2023 21:44:08 +0000
Message-ID: <221652.rc1163362464@nixpkgs.nixlore.dev>
In-Reply-To: <221652.patch.6d777202f4e4@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.patch.6d777202f4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1163362464
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
> @@ -0,0 +1,65 @@
> [...]
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      "$out/${python.sitePackages}/triton/third_party/cuda/bin/ptxas"
> +    patchelf --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}" \
> +      "$out/${python.sitePackages}/triton/_C/libtriton.so"
> +    patchelf --add-needed ${zlib.out}/lib/libz.so \
> +      "$out/${python.sitePackages}/triton/_C/libtriton.so"
> +  '';
> +

`pythonImportsCheck` (or does it still fail because of the circular dependency?)
