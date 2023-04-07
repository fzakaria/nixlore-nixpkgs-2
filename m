From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: fix uncopied resolutions field
Date: Fri, 07 Apr 2023 13:11:56 +0000
Message-ID: <214952.rc1160692047@nixpkgs.nixlore.dev>
In-Reply-To: <214952.rc1152591907@nixpkgs.nixlore.dev>
References: <214952@nixpkgs.nixlore.dev> <214952.rc1152591907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214952#discussion_r1160692047
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -99,9 +99,12 @@ in rec {
> [...]
>  
> +      package = lib.importJSON packageJSON;
> +      workspacePackageResolutions = (package.resolutions or {}) // packageResolutions;
> +
>        workspaceJSON = pkgs.writeText
>          "${name}-workspace-package.json"
> -        (builtins.toJSON { private = true; workspaces = ["deps/**"]; resolutions = packageResolutions; }); # scoped packages need second splat
> +        (builtins.toJSON { private = true; workspaces = ["deps/**"]; resolutions = workspacePackageResolutions; }); # scoped packages need second splat

That works 🎉
