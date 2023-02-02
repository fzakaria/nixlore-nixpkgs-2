From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn2nix: support https://github.com dependencies
Date: Thu, 02 Feb 2023 09:51:53 +0000
Message-ID: <212942.rc1094289807@nixpkgs.nixlore.dev>
In-Reply-To: <212942.rc1092185948@nixpkgs.nixlore.dev>
References: <212942@nixpkgs.nixlore.dev> <212942.rc1092185948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212942#discussion_r1094289807
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
> @@ -126,10 +126,25 @@ function fetchLockedDep(builtinFetchGit) {
> [...]
> +      const [githubUrl, githubRev] = resolved.split("#");
> +      const [, branch] = nameWithVersion.split("#");
> +
> +      return fetchgit(
> +        fileName,
> +        `${githubUrl}.git`,
> +        githubRev,
> +        branch || "master",

:+1: That should work fine and I guess the branch isn't even being used since we also pass a rev
