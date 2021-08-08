From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Sun, 08 Aug 2021 23:23:41 +0000
Message-ID: <132655.rc684844058@nixpkgs.nixlore.dev>
In-Reply-To: <132655.patch.903591e10e23@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev> <132655.patch.903591e10e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#discussion_r684844058
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
> @@ -7,6 +7,7 @@
>  , libseccomp
>  , rpcsvc-proto
>  , libtirpc
> +, linuxPackages

I'm not thrilled about tying this package to a specific `linuxPackages`. Are there any alternatives? Perhaps taking `nvidia_x11` instead, and defaulting to `linuxPackages.nvidia_x11`?
