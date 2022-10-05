From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 05 Oct 2022 01:36:15 +0000
Message-ID: <194345.rc987460428@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc986737541@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc986737541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r987460428
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache.nix b/pkgs/build-support/binary-cache.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  exportReferencesGraph.closure = rootPaths;
> +
> +  preferLocalBuild = true;
> +
> +  PATH = "${buildPackages.coreutils}/bin:${buildPackages.jq}/bin:${buildPackages.python3}/bin:${buildPackages.nix}/bin:${buildPackages.xz}/bin";
> +
> +  builder = builtins.toFile "builder" ''

I assumed `closure-info.nix` has its reasons (minimizing the dependencies somehow?)
