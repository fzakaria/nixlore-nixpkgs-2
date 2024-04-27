From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Sat, 27 Apr 2024 11:32:08 +0000
Message-ID: <254369.c2080460150@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2080460150
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this checks off all the stability requirements for `nixpkgs`, but if you need to package something for personal use, you can do something like this:

  Expand source
```nix
{ fetchFromGitHub
, stdenvNoCC
, yarn-berry
, nodejs
, cacert
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "spectral";
  version = "6.11.1";

  src = fetchFromGitHub {
    owner = "stoplightio";
    repo = "spectral";
    rev = "v${finalAttrs.version}";
    sha256 = "sha256-ivuu7kpVJIn2RiFAe/slMffcisVeq7yeG1TwoXMOMeA=";
  };

  nativeBuildInputs = [ yarn-berry nodejs ];

  yarnOfflineCache = stdenvNoCC.mkDerivation {
    name = "spectral-deps";
    nativeBuildInputs = [ yarn-berry ];
    inherit (finalAttrs) src;

    NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";

    supportedArchitectures = builtins.toJSON {
      os = [ "darwin" "linux" ];
      cpu = [ "arm" "arm64" "ia32" "x64" ];
      libc = [ "glibc" "musl" ];
    };

    configurePhase = ''
      runHook preConfigure

      export HOME="$NIX_BUILD_TOP"
      export YARN_ENABLE_TELEMETRY=0

      yarn config set enableGlobalCache false
      yarn config set cacheFolder $out
      yarn config set supportedArchitectures --json "$supportedArchitectures"

      runHook postConfigure
    '';

    buildPhase = ''
      runHook preBuild

      mkdir -p $out
      yarn install --immutable --mode skip-build

      runHook postBuild
    '';

    dontInstall = true;

    outputHashAlgo = "sha256";
    outputHash = "sha256-yxOOt665fyNjayRic9nlWdwk9RXeQ4oN3e91dOUvjLg=";
    outputHashMode = "recursive";
  };

  configurePhase = ''
    runHook preConfigure

    export HOME="$NIX_BUILD_TOP"
    export YARN_ENABLE_TELEMETRY=0

    yarn config set enableGlobalCache false
    yarn config set cacheFolder $yarnOfflineCache

    runHook postConfigure
  '';

  buildPhase = ''
    runHook preBuild

    yarn install --immutable --immutable-cache
    yarn build
    yarn workspaces focus --all --production

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,lib}

    cp -r node_modules $out/lib/

    for package in packages/*; do
      mkdir -p $out/lib/$package
      cp -r $package/{dist,package.json} $out/lib/$package/
    done

    ln -s $out/lib/node_modules/.bin/spectral $out/bin/spectral

    runHook postInstall
  '';

  fixupPhase = ''
    runHook preFixup

    patchShebangs $out/lib

    runHook postFixup
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    $out/bin/spectral --version
  '';
})
```
