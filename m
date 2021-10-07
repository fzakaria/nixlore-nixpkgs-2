From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: build dtbs in parallel
Date: Thu, 07 Oct 2021 14:56:09 +0000
Message-ID: <106846.rc724263530@nixpkgs.nixlore.dev>
In-Reply-To: <106846.rc724239502@nixpkgs.nixlore.dev>
References: <106846@nixpkgs.nixlore.dev> <106846.rc724239502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106846#discussion_r724263530
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -56,6 +56,8 @@ let
>    # Dependencies that are required to build kernel modules
>    moduleBuildDependencies = optional (lib.versionAtLeast version "4.14") libelf;
>  
> +  buildDTBs = stdenv.platform.kernelDTB or false;

Ah, thanks for checking, I forgot to check if there were DTBs in the result :facepalm: ! We should probably still use the `buildDTBs` variable, setting it to `kernelConf.DTB or stdenv.platform.kernelDTB or false`, in order to prioritise observable kernel config while falling back to the platform default and false otherwise.
