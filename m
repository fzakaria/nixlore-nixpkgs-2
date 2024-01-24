From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-ocl: update to 2023.1.0, intel-oneapi-compiler: update to 2023.1.0
Date: Wed, 24 Jan 2024 12:18:34 +0000
Message-ID: <245000.rc1464832305@nixpkgs.nixlore.dev>
In-Reply-To: <245000.patch.530ea8242d12@nixpkgs.nixlore.dev>
References: <245000@nixpkgs.nixlore.dev> <245000.patch.530ea8242d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245000#discussion_r1464832305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-oneapi-compiler/default.nix b/pkgs/os-specific/linux/intel-oneapi-compiler/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    install -d $out/share/cmake
> +    cp -r opt/intel/oneapi/compiler/2023.1.0/linux/{doc,IntelDPCPP,IntelSYCL} $out/share/cmake
> +    install -d $out/include
> +    cp -r opt/intel/oneapi/compiler/2023.1.0/linux/{include,compiler/{include,perf_headers/c++}}/* $out/include
> +    install -D opt/intel/oneapi/compiler/2023.1.0/linux/bin/* -t $out/bin
> +    cp -r opt/intel/oneapi/compiler/2023.1.0/linux/lib $out
> +    install -Dm644 opt/intel/oneapi/compiler/2023.1.0/linux/compiler/lib/intel64_lin/* -t $out/lib
> +    rm -r $out/lib/clang $out/lib/libOpenCL.so*

Please substitute the version numbers with ${version}
