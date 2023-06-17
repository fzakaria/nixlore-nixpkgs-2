From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations
Date: Sat, 17 Jun 2023 10:19:51 +0000
Message-ID: <238177.rc1233017013@nixpkgs.nixlore.dev>
In-Reply-To: <238177.rc1232991181@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev> <238177.rc1232991181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177#discussion_r1233017013
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -32,30 +44,75 @@
> [...]
> +                    includedEngineArtifacts.platform.${os}.${architecture}))
> +                [ ]
> +                (builtins.attrNames includedEngineArtifacts.platform.${os})))
> +            [ ]
> +            (builtins.attrNames (includedEngineArtifacts.platform or { }))))
> +      );
> +
> +  cacheDir = symlinkJoin {

I don't really understand, could you clarify what you mean? 

The issue is that flutter always looks into it's bin/cache where the `bin` directory is where the flutter executable itself is located. So without copying the executable and everything around it, it cannot be changed.

I think symlinking the artifacts and other cache files together shouldn't cause any issues as long as we make flutter consider the derivation its cache.
