From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: build dtbs in parallel
Date: Thu, 07 Oct 2021 17:16:04 +0000
Message-ID: <106846.rc724380638@nixpkgs.nixlore.dev>
In-Reply-To: <106846.rc724239502@nixpkgs.nixlore.dev>
References: <106846@nixpkgs.nixlore.dev> <106846.rc724239502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106846#discussion_r724380638
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -56,6 +56,8 @@ let
>    # Dependencies that are required to build kernel modules
>    moduleBuildDependencies = optional (lib.versionAtLeast version "4.14") libelf;
>  
> +  buildDTBs = stdenv.platform.kernelDTB or false;

tested again: no kernel rebuild, so presumably still works. not sure about the `config.isSet "DTB"` though since there doesn't seem to be a DTB kconfig option. `hardware.deviceTree` exclusive uses `stdenv.hostPlatform.linux-kernel.DTB` to enable device tree support too, maybe that's the way to go?
