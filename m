From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Fri, 16 Dec 2022 19:21:55 +0000
Message-ID: <206421.rc1051082516@nixpkgs.nixlore.dev>
In-Reply-To: <206421@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1051082516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/hipcc.nix b/pkgs/development/compilers/hip/hipcc.nix
> @@ -0,0 +1,80 @@
> [...]
> +      --replace "complierPath = getRoccmPath()" "complierPath = \"${stdenv.cc}\"" \
> +      --replace "hipClangPath + \"/llc" "\"${llvm}/bin/llc" \
> +      --replace "amdgcnBitcode = roccmPath" "amdgcnBitcode = \"${rocm-device-libs}/amdgcn/bitcode\"" \
> +      --replace "bitcodeFs = roccmPath" "bitcodeFs = \"${rocm-device-libs}/amdgcn/bitcode\"" \
> +      --replace "roccmPath+ \"/lib" "\"${rocm-runtime}/lib" \
> +      --replace "\" + hipClangPath + \"/../lib/clang/\" +" "${stdenv.cc}/resource-root/lib \";" \
> +      --replace "hipClangVersion + \"/lib/linux -lclang_rt.builtins-x86_64 \";" "" \
> +      --replace "roccmPath + \"/bin/rocm_agent_enumerator" "\"${rocminfo}/bin/rocm_agent_enumerator"

With this amount of patching probably using a patch is better and won't slip through on an update.
