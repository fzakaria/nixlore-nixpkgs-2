From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 09 Dec 2022 23:03:44 +0000
Message-ID: <205351.rc1044901803@nixpkgs.nixlore.dev>
In-Reply-To: <205351.rc1044819088@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.rc1044819088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1044901803
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -0,0 +1,69 @@
> +{ config

Nvidia is very flexible in terms of what flags you can use and I'm trying hard not to be prescriptive about what is best for Nix (see my note).  I've tried to keep the most common mappings Nix used already as prior art for the PR.

Docs: https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/

There is SASS code and PTX (JIT kernels).  A basic understanding can be found here: https://stackoverflow.com/questions/35656294/cuda-how-to-use-arch-and-code-and-sm-vs-compute

Most Cuda samples appear to use target real architectures and a final PTX so they can be forward compatible.  That strikes me as a reasonable default.  My recommendation for a developer adding CUDA 12 would be to look at the toolkit release notes which have historically covered new and removed compute capabilities.

Library owners have it harder - they have to know how it is used and if they want SASS or PTX.  Again, I tried to match what Nix already had.

In terms of best practices for defaults, one might consider:
- Is this a supported compile architecture?  If it it is supported, is it deprecated (warnings during compile)?
- Am I looking for maximum compatibility for a wide variety of users (including older hardware)?
- Am I looking to reduce output size or compile time (reducing the options list will help)
- Do I need to provide future support for hardware that does not yet exist?
- Do I need a specific feature from a mid-generation card?
- Does my library need PTX (JIT kernels) because I am always building code it wants to compile itself

I don't think this is a one-size-fits-all.  If you're building this yourself already, you will likely want to target the specific cards you have and use.
