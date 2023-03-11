From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix #220357; use -Xfatbin=-compress-all; prune default cudaCapabilities
Date: Sat, 11 Mar 2023 01:56:00 +0000
Message-ID: <220402.rc1133008764@nixpkgs.nixlore.dev>
In-Reply-To: <220402.patch.bdfb61e117c2@nixpkgs.nixlore.dev>
References: <220402@nixpkgs.nixlore.dev> <220402.patch.bdfb61e117c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220402#discussion_r1133008764
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -160,7 +160,7 @@ backendStdenv.mkDerivation rec {
>      if [ -z "\''${CUDAHOSTCXX-}" ]; then
>        export CUDAHOSTCXX=${backendStdenv.cc}/bin;
>      fi
> -    export NVCC_PREPEND_FLAGS+=' --compiler-bindir=${backendStdenv.cc}/bin'
> +    export NVCC_PREPEND_FLAGS+=' --compiler-bindir=${backendStdenv.cc}/bin -Xfatbin=-compress-all'

could we add a comment (in nix) clarifying what this does and why it's important?
