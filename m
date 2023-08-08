From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: refactor
Date: Tue, 08 Aug 2023 02:38:15 +0000
Message-ID: <246393.rc1286538085@nixpkgs.nixlore.dev>
In-Reply-To: <246393.patch.e0f32f89449c@nixpkgs.nixlore.dev>
References: <246393@nixpkgs.nixlore.dev> <246393.patch.e0f32f89449c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246393#discussion_r1286538085
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/build-package.nix b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
> @@ -44,6 +44,13 @@ stdenv.mkDerivation (rec {
>      outputHashMode = "recursive";
>      outputHash = mvnHash;
>    } // mvnFetchExtraArgs);
> +in
> +stdenv.mkDerivation (builtins.removeAttrs args [ "mvnFetchExtraArgs" ] // {
> +  inherit fetchedMavenDeps;
> +
> +  nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [

Can't believe this was missing.
probably should be a default argument to the function though so we can override it.
