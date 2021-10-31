From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Sun, 31 Oct 2021 06:19:01 +0000
Message-ID: <141959.rc739763208@nixpkgs.nixlore.dev>
In-Reply-To: <141959.rc739762394@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev> <141959.rc739762394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#discussion_r739763208
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -115,6 +117,10 @@ stdenv.mkDerivation {
>    # See https://github.com/Homebrew/homebrew-core/commit/dfa3ccf1e7d3901e371b5140b935839ba9d8b706
>    ++ lib.optional stdenv.isDarwin "TKFRAMEWORK=/nonexistent";
>  
> +  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

Thanks, that's the reason. I will update this PR tomorrow.
