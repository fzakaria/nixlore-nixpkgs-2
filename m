From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: build dtbs in parallel
Date: Thu, 07 Oct 2021 15:08:23 +0000
Message-ID: <106846.rc724275058@nixpkgs.nixlore.dev>
In-Reply-To: <106846.rc724239502@nixpkgs.nixlore.dev>
References: <106846@nixpkgs.nixlore.dev> <106846.rc724239502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106846#discussion_r724275058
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

sounds good :D we've also just noticed that on the PBP at least there is no `stdenv.platform.kernelDTB` key, and `kernelDTB` does not seem to appear in the entirety of nixpkgs. there is `stdenv.targetPlatform.linux-kernel.DTB` though, did it get renamed in the almost-year since you opened this PR?
