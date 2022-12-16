From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 16 Dec 2022 07:47:02 +0000
Message-ID: <205351.rc1050455594@nixpkgs.nixlore.dev>
In-Reply-To: <205351.rc1044813928@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.rc1044813928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1050455594
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -2,11 +2,10 @@
>  , opencv3, gtest, blas, gomp, llvmPackages, perl
>  , cudaSupport ? config.cudaSupport or false, cudaPackages ? {}, nvidia_x11
>  , cudnnSupport ? cudaSupport
> -, cudaCapabilities ? [ "3.7" "5.0" "6.0" "7.0" "7.5" "8.0" "8.6" ]

> Some packages even optionally take in cudaPackages, so you cannot just default it.

Yes, this is the pattern that we are in the process of migrating towards atm.

> I'm open to modifications to the PR if you have a suggested approach (Nix is not my day-to-day, so I could be missing a good idiom here), but if you no longer feel strongly this is something people will use then I'd propose keeping things clean and readable for the majority of users.

Thanks for your thorough explanation. I understand better now. Personally I think I would have opted for a single, standardized definition of capabilities in `cudaFlags` and then helper functions to map those flags into common representations, with each package putting the global flags together with the appropriate serialization. But I'm really splitting hairs here. I think this looks solid, and it will be a welcome change relative to the current SOTA

Marking this as resolved
