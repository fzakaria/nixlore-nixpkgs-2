From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: preserve top-level package.json resolutions field in workspace
Date: Wed, 23 Mar 2022 00:11:07 +0000
Message-ID: <128119.rc832730038@nixpkgs.nixlore.dev>
In-Reply-To: <128119.rc832725973@nixpkgs.nixlore.dev>
References: <128119@nixpkgs.nixlore.dev> <128119.rc832725973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128119#discussion_r832730038
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -170,6 +171,8 @@ in rec {
>  
>      packageGlobs = package.workspaces;
>  
> +    packageResolutions = package.resolutions;

Hm good point. It would serialize to `null` in the resultant JSON, which yarn/npm may or may not handle correctly. I switched it to default to an empty attribute set.
