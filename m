From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn2nix: support https://github.com dependencies
Date: Thu, 02 Feb 2023 10:18:42 +0000
Message-ID: <212942.rc1094322855@nixpkgs.nixlore.dev>
In-Reply-To: <212942.rc1092185948@nixpkgs.nixlore.dev>
References: <212942@nixpkgs.nixlore.dev> <212942.rc1092185948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212942#discussion_r1094322855
X-GitHub-Login: lilyinstarlight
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

I also realized some time after commenting that branch probably won't even matter. Thank you for the change though!
