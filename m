From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numactl: enable on all linux platforms
Date: Sat, 20 Feb 2021 05:01:59 +0000
Message-ID: <113746.rc579596645@nixpkgs.nixlore.dev>
In-Reply-To: <113746.patch.d84c45d40763@nixpkgs.nixlore.dev>
References: <113746@nixpkgs.nixlore.dev> <113746.patch.d84c45d40763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113746#discussion_r579596645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numactl/default.nix b/pkgs/os-specific/linux/numactl/default.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
>      patchShebangs test
>    '';
>  
> +  LDFLAGS = lib.optionalString stdenv.hostPlatform.isRiscV "-latomic";

You are sure this should not be targetPlatform?
