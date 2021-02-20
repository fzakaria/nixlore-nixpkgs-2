From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numactl: enable on all linux platforms
Date: Sat, 20 Feb 2021 05:08:52 +0000
Message-ID: <113746.rc579597416@nixpkgs.nixlore.dev>
In-Reply-To: <113746.rc579596645@nixpkgs.nixlore.dev>
References: <113746@nixpkgs.nixlore.dev> <113746.rc579596645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113746#discussion_r579597416
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numactl/default.nix b/pkgs/os-specific/linux/numactl/default.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
>      patchShebangs test
>    '';
>  
> +  LDFLAGS = lib.optionalString stdenv.hostPlatform.isRiscV "-latomic";

The targetPlatform only really makes sense for compilers which might "target" (build executables for) a different platform from the one they're running on. AFAIK this isn't the case for numactl, which is just a library and a set of utilities for the host platform.
