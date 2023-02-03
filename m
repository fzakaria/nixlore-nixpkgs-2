From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Fri, 03 Feb 2023 10:03:56 +0000
Message-ID: <194345.rc1095616904@nixpkgs.nixlore.dev>
In-Reply-To: <194345.patch.d1a2a16a3a02@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.patch.d1a2a16a3a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1095616904
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/default.nix b/pkgs/build-support/binary-cache/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  exportReferencesGraph.closure = rootPaths;
> +
> +  preferLocalBuild = true;
> +
> +  PATH = "${buildPackages.coreutils}/bin:${buildPackages.jq}/bin:${buildPackages.python3}/bin:${buildPackages.nix}/bin:${buildPackages.xz}/bin";
> +
> +  builder = builtins.toFile "builder" ''

I don't think bypassing the stdenv scripts is necessary anymore since https://github.com/NixOS/nixpkgs/pull/175649 was merged. I do think we should bypass the usual phases, which is what `buildCommand` achieves.

```suggestion
  nativeBuildInputs = [ buildPackages.coreutils buildPackages.jq buildPackages.python3 buildPackages.nix buildPackages.xz ];

  buildCommand = ''
```
