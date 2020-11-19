From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: Splice packages to better support cross
Date: Thu, 19 Nov 2020 16:33:32 +0000
Message-ID: <104201.rc527027360@nixpkgs.nixlore.dev>
In-Reply-To: <104201.patch.b57c5d44569e@nixpkgs.nixlore.dev>
References: <104201@nixpkgs.nixlore.dev> <104201.patch.b57c5d44569e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104201#discussion_r527027360
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -14,13 +14,70 @@ with pkgs;
> [...]
> +            selfBuildBuild = pythonPackagesBuildBuild;
> +            selfBuildHost = pythonForBuild.pkgs;
> +            selfBuildTarget = pythonPackagesBuildTarget;
> +            selfHostHost = pythonPackagesHostHost;
> +            selfTargetTarget = pythonPackagesTargetTarget;
> +          };
> +          keep = self: {
> +            # TODO maybe only define these here so nothing is needed to be kept in sync.

Why are these copied here?
