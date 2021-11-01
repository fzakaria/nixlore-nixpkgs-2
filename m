From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Mon, 01 Nov 2021 12:54:31 +0000
Message-ID: <141959.rc740188809@nixpkgs.nixlore.dev>
In-Reply-To: <141959.rc739762394@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev> <141959.rc739762394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#discussion_r740188809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -115,6 +117,10 @@ stdenv.mkDerivation {
>    # See https://github.com/Homebrew/homebrew-core/commit/dfa3ccf1e7d3901e371b5140b935839ba9d8b706
>    ++ lib.optional stdenv.isDarwin "TKFRAMEWORK=/nonexistent";
>  
> +  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

It s totally fine if this goes to staging. We don't need to try to reduce rebuilds if the solution is working.



----


@ofborg eval
