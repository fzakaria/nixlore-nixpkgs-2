From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 26 Oct 2023 08:25:57 +0000
Message-ID: <257780.rc1372781813@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1372781813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30692,15 +30692,17 @@ with pkgs;
> [...]
> +  blender-lts = blenderVersions.lts;
> +
> +  blender-hip = blenderVersions.stable.override { hipSupport = true; };
> +
> +  blender-hip-lts = blenderVersions.lts.override { hipSupport = true; };
>  
> -  blender-with-packages = callPackage ../applications/misc/blender/wrapper.nix { };
> +  blender-with-packages = blenderVersions.stable.withPackages; # Backwards compatibility

Please move this to aliases
