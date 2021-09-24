From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Fri, 24 Sep 2021 08:33:07 +0000
Message-ID: <132655.rc715422350@nixpkgs.nixlore.dev>
In-Reply-To: <132655.patch.903591e10e23@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev> <132655.patch.903591e10e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#discussion_r715422350
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
> @@ -7,6 +7,7 @@
>  , libseccomp
>  , rpcsvc-proto
>  , libtirpc
> +, nvidia_x11

I'm not sure this is the right way to go. For all other CUDA related packages we try hard to not directly link against linuxPackages.nvidia_x11. The issue here is that if you run non-NixOS Linux your kernel version will most likely not match whatever is currently linuxPackages.
Also for NixOS this solution is not ideal as it breaks using different channels for different packages.

I'm sorry that I don't have an alternative solution, but I just wanted to point out that the `/run/` solution is there for good reason.
