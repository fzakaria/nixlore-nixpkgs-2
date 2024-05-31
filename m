From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsBuildBuild.pkgsi686Linux in pkgsCross is build for cross platform
Date: Fri, 31 May 2024 18:22:25 +0000
Message-ID: <212494.c2142772298@nixpkgs.nixlore.dev>
In-Reply-To: <212494@nixpkgs.nixlore.dev>
References: <212494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212494#issuecomment-2142772298
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my branch mentioned above:

```
nix-repl> pkgs.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild.stdenv.hostPlatform.system
"x86_64-linux"

nix-repl> pkgs.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild.pkgsi686Linux.stdenv.hostPlatform.system
"i686-linux"

nix-repl> pkgs.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild.pkgsMusl.stdenv.hostPlatform.system
"x86_64-linux"

nix-repl> pkgs.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild.pkgsi686Linux.stdenv.buildPlatform.system
"x86_64-linux"

nix-repl> pkgs.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild.pkgsi686Linux.buildPackages.stdenv.buildPlatform.system
"x86_64-linux"

nix-repl> pkgs.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild.pkgsi686Linux.buildPackages.stdenv.hostPlatform.system
"x86_64-linux"
```

This looks a lot more what you'd expect, I guess?
