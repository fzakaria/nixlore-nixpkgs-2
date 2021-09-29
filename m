From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Guile: init at 3.0
Date: Wed, 29 Sep 2021 11:26:44 +0000
Message-ID: <139858.rc718413027@nixpkgs.nixlore.dev>
In-Reply-To: <139858.patch.4e7399a3e529@nixpkgs.nixlore.dev>
References: <139858@nixpkgs.nixlore.dev> <139858.patch.4e7399a3e529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139858#discussion_r718413027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +  outputs = [ "out" "dev" "info" ];
> +  setOutputFlags = false; # $dev gets into the library otherwise
> +
> +  depsBuildBuild = [
> +    buildPackages.stdenv.cc
> +  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
> +    pkgsBuildBuild.guile;

```suggestion
  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) pkgsBuildBuild.guile;
```
