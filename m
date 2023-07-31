From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: refactor
Date: Mon, 31 Jul 2023 20:50:45 +0000
Message-ID: <246393.rc1279866425@nixpkgs.nixlore.dev>
In-Reply-To: <246393.rc1279847322@nixpkgs.nixlore.dev>
References: <246393@nixpkgs.nixlore.dev> <246393.rc1279847322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246393#discussion_r1279866425
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/build-package.nix b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
> @@ -53,4 +60,8 @@ stdenv.mkDerivation (rec {
>  
>      runHook postBuild
>    '';
> -} // builtins.removeAttrs args [ "mvnFetchExtraArgs" ])
> +
> +  meta = args.meta or { } // {
> +    platforms = args.meta.platforms or maven.meta.platforms;

> I thought nix would just outright refuse to build if your platform wasn't inside of `meta.platforms`... If that is not so, I am certainly learning new things. 😅

The package can still be built if `meta.platforms` is not defined, but Hydra will only build it on `x86_64-linux`.
