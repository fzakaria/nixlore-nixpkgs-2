From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: use yarn lockfile integrity field whenever possible
Date: Sat, 04 Dec 2021 06:19:17 +0000
Message-ID: <119522.rc762392215@nixpkgs.nixlore.dev>
In-Reply-To: <119522.patch.487aaa905f78@nixpkgs.nixlore.dev>
References: <119522@nixpkgs.nixlore.dev> <119522.patch.487aaa905f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119522#discussion_r762392215
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
> @@ -90,14 +90,21 @@ function fetchLockedDep(builtinFetchGit) {
> [...]
>  
> -    const sha = sha1OrRev
> +    var sha = sha1OrRev
> +
> +    var algo = "sha1"
> +
> +    if (pkg.integrity) {
> +      algo = pkg.integrity.split("-", 1)

This will return an array.
