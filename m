From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 09 Dec 2022 20:26:25 +0000
Message-ID: <205351.rc1044819088@nixpkgs.nixlore.dev>
In-Reply-To: <205351.patch.afa79fafe074@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.patch.afa79fafe074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1044819088
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -0,0 +1,69 @@
> +{ config

Overall, this looks great but are there docs that we can link to that explain these various settings? For example, some questions I can foresee readers asking:
* Where is the mapping from CUDA major versions to `defaultCudaCapabilities` coming from? When someone goes to add a new CUDA major version, where should they look to determine what to add to `defaultCudaCapabilities`?
* What is the significance of the "+PTX", gencode, and sm versions of capabilities?
* In `defaultCudaCapabilities`, why is `cuda10` a superset of `cuda9` but `cuda11` is not a superset of `cuda10`?
* What's the difference between an arch and a capability?

I know some of these questions may seem annoying, but easier to do O(1) work writing them down now than having to answer O(n) questions from people in the future.
