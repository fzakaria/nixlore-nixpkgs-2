From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rocm-opencl-icd: init at 3.5.0
Date: Mon, 13 Jul 2020 16:31:32 +0000
Message-ID: <92914.rc453777634@nixpkgs.nixlore.dev>
In-Reply-To: <92914.patch.c0eec29dfb1e@nixpkgs.nixlore.dev>
References: <92914@nixpkgs.nixlore.dev> <92914.patch.c0eec29dfb1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92914#discussion_r453777634
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocm-opencl-runtime/default.nix b/pkgs/development/libraries/rocm-opencl-runtime/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  # - fix the ICD installation path for NixOS
> +  # - skip building llvm and rocm-opencl-driver
> +  # - fix a clang header path
> +  # - explicitly link libamdocl64.so to everything it
> +  #   needs from lld, llvm, and clang.
> +  # - give oclruntime a dependency on oclrocm. Without this, only
> +  #   parallel builds succeed because oclrocm coincidentally finishes
> +  #   building before the build of oclruntime starts.

I think these comments no longer apply?
