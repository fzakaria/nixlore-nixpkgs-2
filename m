From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tabby
Date: Mon, 14 Oct 2024 18:23:46 +0000
Message-ID: <233509.c2411955419@nixpkgs.nixlore.dev>
In-Reply-To: <233509@nixpkgs.nixlore.dev>
References: <233509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-2411955419
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first time trying to make Nix packages, I made some progress and found out that the big problem is tabby upstream is a monorepo without using yarn's `workspace`. They have many packages in separated sub-folders with individual `yarn.lock`. 

## 1st attempt: Using `mkYarnPackage` and `fetchYarnDeps`

```nix
{ mkYarnPackage, fetchgit, jq, runCommand, fetchYarnDeps, git }:

mkYarnPackage rec {
  pname = "tabby-terminal";
  version = "1.0.215";

  src = fetchgit {
    url = "https://github.com/Eugeny/tabby";
    rev = "refs/tags/v${version}";
    hash = "sha256-JLOVw2B3bTOcjE2qVId8pITqy0KgxegXLsFky6ggs3E=";
    leaveDotGit = true;
  };

  # mkYarnPackage required name and version in package.json which is missing from tabby upstream
  packageJSON = runCommand "package.json" { } ''
    cat ${src}/package.json | ${jq}/bin/jq '.name="tabby" | .version="${version}"' > $out
  '';

  # bump pug dependency version in lockfile to v3
  # (already set in package.json resolutions, but yarn install still throw an error without the patch)
  yarnLock = runCommand "yarn.lock" { } ''
    cat ${src}/yarn.lock | sed -rE 's/pug@\^2.0.0-alpha7,\ pug@\^2.0.0-rc.2,\ //g' | sed -rE 's/2.0.0-alpha7|2.0.0-rc.2/3/g' > $out
  '';

  offlineCache = fetchYarnDeps {
    inherit yarnLock;
    hash = "sha256-9LIeuafM+460eZENrkiWzNkgibCpvwTYpRRFaengPn0=";
  };

  yarnFlags = [ "--no-progress" ];

  configurePhase = ''
    ln -s $node_modules node_modules
  '';

  extraBuildInputs = [ git ];

  buildPhase = ''
    git tag v${version}
    yarn --offline build
  '';

  doDist = false;
}
```

With the current implementation of `mkYarnPackage` and `fetchYarnDeps`, only root `node_modules` corresponding to the root `package.json` and `yarn.lock` will be created. The build failed because `node_modules` in every sub-package does not exist.

## 2nd attempt: Use `fetchYarnDeps` with concatenated `yarn.lock` in `mkDerivation`

```nix

{ stdenv, fetchgit, runCommand, fetchYarnDeps, git, fixup_yarn_lock, yarn
, nodejs }:
stdenv.mkDerivation rec {
  pname = "tabby-terminal";
  version = "1.0.215";

  nativeBuildInputs = [ git yarn nodejs ];

  src = fetchgit {
    url = "https://github.com/Eugeny/tabby";
    rev = "refs/tags/v${version}";
    hash = "sha256-JLOVw2B3bTOcjE2qVId8pITqy0KgxegXLsFky6ggs3E=";
    leaveDotGit = true;
  };

  offlineCache = fetchYarnDeps {
    # concat yan.lock and bump pug dependency version in lockfile to v3
    yarnLock = runCommand "yarn.lock" { } ''
      cat ${src}/yarn.lock ${src}/*/yarn.lock |
      sed -rE 's/pug@\^2.0.0-alpha7,\ pug@\^2.0.0-rc.2,\ //g' |
      sed -rE 's/2.0.0-alpha7|2.0.0-rc.2/3/g' > $out
    '';
    hash = "sha256-uJRJRn2cWR6+pfxW5+Q//g5rYzr5CoUDcnVUACUMRPg=";
  };

  configurePhase = ''
    export HOME=$PWD/yarn_home
    yarn config --offline set yarn-offline-mirror $offlineCache
    git tag v${version}
  '';

  buildPhase = ''
    find . -type f -name 'yarn.lock' -exec ${fixup_yarn_lock}/bin/fixup_yarn_lock {} \;

    yarn install --offline --prefer-offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive

    yarn --offline build
  '';
}
```

This failed because `yarn install` couldn't find some packages inside the offline cache created by `fetchYarnDeps`. I think naively concatenated `yarn.lock` was processed differently between `fetchYarnDeps` and `yarn install`.

## Suggestion (from what I found)
Manual patching non-standard mono repo on the Nix side looks like painful work (at least for me who do it for the first time). If we can refactor the upstream repo to use yarn workspace as suggested in https://github.com/Eugeny/tabby/issues/2334, packaging in Nix should be easier.

They also use `yarn-berry` on the upstream, I'm not sure if we will have an incompatibility issue with `yarn2nix`.
