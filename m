From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: build dtbs in parallel
Date: Fri, 08 Oct 2021 09:43:57 +0000
Message-ID: <106846.rc724864379@nixpkgs.nixlore.dev>
In-Reply-To: <106846.rc724239502@nixpkgs.nixlore.dev>
References: <106846@nixpkgs.nixlore.dev> <106846.rc724239502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106846#discussion_r724864379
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

Sorry, got the definition completely wrong, I thoroughly misunderstood what you'd written at the beginning >_< fixed, episode 2. And it built with DTBs :)
