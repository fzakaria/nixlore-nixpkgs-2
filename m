From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (k)vdo: init
Date: Fri, 14 Jan 2022 14:05:55 +0000
Message-ID: <154981.rc784868472@nixpkgs.nixlore.dev>
In-Reply-To: <154981.rc784557345@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev> <154981.rc784557345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981#discussion_r784868472
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvdo/default.nix b/pkgs/os-specific/linux/kvdo/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  dontConfigure = true;
> +
> +  KSRC = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
> +  INSTALL_MOD_PATH = placeholder "out";
> +
> +  buildPhase = ''

I copied that from `dpdk-kmods`. I figured out a different way now, but specifying `makeFlags` in nix leads to escaping which breaks it, so I'm setting it in `preBuild` (copied from `amdgpu-pro`).
