From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Fri, 21 Apr 2023 16:46:05 +0000
Message-ID: <227420.rc1173979100@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.8c168726c51e@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.8c168726c51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1173979100
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/bin.nix b/pkgs/development/python-modules/openai-triton/bin.nix
> @@ -0,0 +1,69 @@
> [...]
> +  postFixup = ''
> +    chmod +x "$out/${python.sitePackages}/triton/third_party/cuda/bin/ptxas"
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      "$out/${python.sitePackages}/triton/third_party/cuda/bin/ptxas"
> +    patchelf --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}" \
> +      "$out/${python.sitePackages}/triton/_C/libtriton.so"
> +    patchelf --add-needed ${zlib.out}/lib/libz.so \
> +      "$out/${python.sitePackages}/triton/_C/libtriton.so"

autoPatchelf should be able to do this as well, I expect?
