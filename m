From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk*: Make bootstrap headless
Date: Mon, 03 Oct 2022 16:37:31 +0000
Message-ID: <192632.c1265730223@nixpkgs.nixlore.dev>
In-Reply-To: <192632@nixpkgs.nixlore.dev>
References: <192632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192632#issuecomment-1265730223
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

introduced a eval failure
```
nixpkgs-release-checks> checking Nixpkgs on x86_64-darwin
nixpkgs-release-checks> ++ nix-env -f /nix/store/xyrcgsn1csg26w12cpz9z8p1x8szypp6-source --show-trace --argstr system x86_64-darwin --arg config '{ allowAliases = false; }' --option experimental-features no-url-literals -qa --drv-pa
th --system-filter '*' --system --option build-users-group ''
nixpkgs-release-checks> error: anonymous function at /nix/store/xyrcgsn1csg26w12cpz9z8p1x8szypp6-source/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix:3:1 called with unexpected argument 'gtkSupport'
nixpkgs-release-checks>        at /nix/store/xyrcgsn1csg26w12cpz9z8p1x8szypp6-source/lib/customisation.nix:69:16:
nixpkgs-release-checks>            68|     let
nixpkgs-release-checks>            69|       result = f origArgs;
nixpkgs-release-checks>              |                ^
nixpkgs-release-checks>            70|
nixpkgs-release-checks>        … while evaluating 'makeOverridable'
nixpkgs-release-checks>        at /nix/store/xyrcgsn1csg26w12cpz9z8p1x8szypp6-source/lib/customisation.nix:67:24:
nixpkgs-release-checks>            66|   */
nixpkgs-release-checks>            67|   makeOverridable = f: origArgs:
nixpkgs-release-checks>              |                        ^
nixpkgs-release-checks>            68|     let
nixpkgs-release-checks>        … from call site
nixpkgs-release-checks>        at /nix/store/xyrcgsn1csg26w12cpz9z8p1x8szypp6-source/lib/customisation.nix:77:41:
nixpkgs-release-checks>            76|       # Re-call the function but with different arguments
nixpkgs-release-checks>            77|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
nixpkgs-release-checks>              |                                         ^
nixpkgs-release-checks>            78|       # Change the result of the function call by applying g to it
nixpkgs-release-checks>        … while evaluating anonymous lambda
nixpkgs-release-checks>        at /nix/store/xyrcgsn1csg26w12cpz9z8p1x8szypp6-source/lib/customisation.nix:77:32:
nixpkgs-release-checks>            76|       # Re-call the function but with different arguments
nixpkgs-release-checks>            77|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
nixpkgs-release-checks>              |                                ^
nixpkgs-release-checks>            78|       # Change the result of the function call by applying g to it
nixpkgs-release-checks>        … from call site
nixpkgs-release-checks>        at /nix/store/xyrcgsn1csg26w12cpz9z8p1x8szypp6-source/pkgs/top-level/java-packages.nix:48:12:
nixpkgs-release-checks>            47|       if   adoptopenjdk.jdk-hotspot.meta.available
nixpkgs-release-checks>            48|       then adoptopenjdk.jdk-hotspot.override { gtkSupport = false; }
nixpkgs-release-checks>              |            ^
nixpkgs-release-checks>            49|       else callPackage path args;
nixpkgs-release-checks>        … while evaluating 'mkBootstrap'
nixpkgs-release-checks>        at /nix/store/xyrcgsn1csg26w12cpz9z8p1x8szypp6-source/pkgs/top-level/java-packages.nix:45:39:
nixpkgs-release-checks>            44|
nixpkgs-release-checks>            45|     mkBootstrap = adoptopenjdk: path: args:
nixpkgs-release-checks>              |                                       ^
nixpkgs-release-checks>            46|       /* adoptopenjdk not available for i686, so fall back to our old builds for bootstrapping */
nixpkgs-release-checks>        … from call site
nixpkgs-release-checks>        at /nix/store/xyrcgsn1csg26w12cpz9z8p1x8szypp6-source/pkgs/top-level/java-packages.nix:101:27:
nixpkgs-release-checks>           100|
nixpkgs-release-checks>           101|     openjdk11-bootstrap = mkBootstrap adoptopenjdk-11
nixpkgs-release-checks>              |                           ^
nixpkgs-release-checks>           102|       ../development/compilers/openjdk/bootstrap.nix
nixpkgs-release-checks>        … while evaluating the attribute 'compiler.openjdk11-bootstrap'
nixpkgs-release-checks>        at /nix/store/xyrcgsn1csg26w12cpz9z8p1x8szypp6-source/pkgs/top-level/java-packages.nix:101:5:
nixpkgs-release-checks>           100|
nixpkgs-release-checks>           101|     openjdk11-bootstrap = mkBootstrap adoptopenjdk-11
nixpkgs-release-checks>              |     ^
nixpkgs-release-checks>           102|       ../development/compilers/openjdk/bootstrap.nix
```
