From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: fix overriding of interpreters, closes #163639
Date: Wed, 20 Apr 2022 19:27:59 +0000
Message-ID: <169475.rc854483873@nixpkgs.nixlore.dev>
In-Reply-To: <169475.patch.e99a4ac1a40e@nixpkgs.nixlore.dev>
References: <169475@nixpkgs.nixlore.dev> <169475.patch.e99a4ac1a40e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169475#discussion_r854483873
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -83,19 +83,22 @@ let
> [...]
> -    pythonOnBuildForTarget = pkgsBuildTarget.${pythonAttr};
> -    pythonOnHostForHost = pkgsHostHost.${pythonAttr};
> -    pythonOnTargetForTarget = pkgsTargetTarget.${pythonAttr} or {};
> +    pythonOnBuildForBuild = override pkgsBuildBuild.${pythonAttr};
> +    pythonOnBuildForHost = override pkgsBuildHost.${pythonAttr};
> +    pythonOnBuildForTarget = override pkgsBuildTarget.${pythonAttr};
> +    pythonOnHostForHost = override pkgsHostHost.${pythonAttr};
> +    pythonOnTargetForTarget = (override pkgsTargetTarget.${pythonAttr}) or {};

This doesn't look right, the `or` fallback would break.
```suggestion
    pythonOnTargetForTarget = if lib.hasAttr pythonAttr pkgsTargetTarget then (override pkgsTargetTarget.${pythonAttr}) else {};
```
