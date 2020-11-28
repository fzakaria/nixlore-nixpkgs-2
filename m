From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: rename internal parameters related to splicing and fix splicing
Date: Sat, 28 Nov 2020 16:14:00 +0000
Message-ID: <105155.rc532056384@nixpkgs.nixlore.dev>
In-Reply-To: <105155.patch.6cf25f9dbdef@nixpkgs.nixlore.dev>
References: <105155@nixpkgs.nixlore.dev> <105155.patch.6cf25f9dbdef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105155#discussion_r532056384
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -67,11 +67,12 @@ let
> [...]
> -    pythonPackagesHostHost = pkgsHostHost.${pythonAttr};
> -    pythonPackagesTargetTarget = pkgsTargetTarget.${pythonAttr} or {};
> +    inherit hasDistutilsCxxPatch;
> +    pythonForBuildOnBuild = pkgsBuildBuild.${pythonAttr};
> +    pythonForBuildOnHost = pkgsBuildHost.${pythonAttr};
> +    pythonForBuildOnTarget = pkgsBuildTarget.${pythonAttr};
> +    pythonForHostOnHost = pkgsHostHost.${pythonAttr};
> +    pythonForTargetOnTarget = pkgsTargetTarget.${pythonAttr} or {};

Maybe have it evaluate to `null` for TargetOnTarget`? That would be a bit more annoying for selfTargetTarget further down.
