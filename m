From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Sat, 16 Sep 2023 21:32:53 +0000
Message-ID: <252047.rc1328011724@nixpkgs.nixlore.dev>
In-Reply-To: <252047.rc1326634457@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.rc1326634457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1328011724
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -61,17 +67,24 @@ let
> [...]
> +    sha256 = "sha256-ZpqOxwpqrFqwaR+SkEki9aZhTzsRLh9Rd1tYCC9uukk=";
>    };
>  
>    panmirrorModules = mkYarnModules rec {
>      inherit pname version;
>      packageJSON = ./package.json;
> -    yarnLock = "${src}/src/gwt/panmirror/src/editor/yarn.lock";
> +    yarnLock = ./yarn.lock;

There's actually a node.js-related error, although it doesn't seem to be a problem. The OCD in me would still like it to go away. If anybody has ideas how to fix it, please don't hold back.

     [exec] Error: Cannot find module '/nix/store/gv66dg8gjckw42m0iwnyh9zx440da9bl-source/apps/panmirror/fuse'
     [exec]     at Module._resolveFilename (node:internal/modules/cjs/loader:1077:15)
     [exec]     at Module._load (node:internal/modules/cjs/loader:922:27)
     [exec]     at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:81:12)
     [exec]     at node:internal/main/run_main_module:23:47 {
     [exec]   code: 'MODULE_NOT_FOUND',
     [exec]   requireStack: []
     [exec] }
     [exec] 
     [exec] Node.js v18.17.1
     [exec] Result: 1
