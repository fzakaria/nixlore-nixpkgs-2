From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn2nix: support https://github.com dependencies
Date: Tue, 31 Jan 2023 16:28:36 +0000
Message-ID: <212942.rc1092185948@nixpkgs.nixlore.dev>
In-Reply-To: <212942.patch.871baa270de9@nixpkgs.nixlore.dev>
References: <212942@nixpkgs.nixlore.dev> <212942.patch.871baa270de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212942#discussion_r1092185948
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

```suggestion
        branch || "HEAD",
```

Does using HEAD instead of master here fallback correctly?
