From: "tobz619" <tobz619@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `deemix-gui`
Date: Sun, 16 Nov 2025 23:01:14 +0000
Message-ID: <171111.c3539451127@nixpkgs.nixlore.dev>
In-Reply-To: <171111@nixpkgs.nixlore.dev>
References: <171111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171111#issuecomment-3539451127
X-GitHub-Login: tobz619
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my example `deemix-gui.nix`

```nix
{ lib
, stdenv
, fetchFromGitLab
, electron_38
, fixup-yarn-lock
, bash
, makeDesktopItem
, git
, fetchYarnDeps
, makeWrapper
, wrapGAppsHook3
, libXcursor
, mkYarnPackage
, autoPatchelfHook
, libdrm
, sane-backends
, alsa-lib
, mesa
, libxkbcommon
, nss
, libX11
, yarn
, webpack-cli 
, esbuild
, nodejs
, pkg-config
}:

let 
  electron = electron_38;

in

stdenv.mkDerivation rec {
  pname = "deemix-gui";
  version = "3.6.14";

  localSrc = ./.;

  src = fetchFromGitLab {
    repo = "deemix-gui";
    owner = "RemixDev";
    rev = "5d447b6035d9771757db9340da87a0375606971f";
    hash = "sha256-VVkKHbK11009aymNDnG/I03xT0mwnHqSkiKrHtmGuZc=";
    fetchSubmodules = true;
    leaveDotGit = true;
  };

  postPatch = ''
    patch yarn.lock $localSrc/base-yarnLock.diff
    patch webui/yarn.lock $localSrc/webui-yarnLock.diff
    diff -u server/yarn.lock $localSrc/server-yarn.lock > server-yarnLock.diff
    patch server/yarn.lock server-yarnLock.diff
    fixup-yarn-lock yarn.lock
    fixup-yarn-lock server/yarn.lock
    fixup-yarn-lock webui/yarn.lock
    patch package.json $localSrc/packageJSON.diff

    substituteInPlace webui/package.json \
      --replace-fail ': "esbuild' ': "${esbuild}/bin/esbuild'

  '';

  configurePhase = ''
    runHook preConfigure

    export HOME=$(mktemp -d)

    # yarn config set yarn-offline-mirror-pruning true

    yarn config --offline set yarn-offline-mirror ${offlineCache}
    yarn install --offline --frozen-lockfile --ignore-scripts --ignore-platform --non-interactive

    yarn config set yarn-offline-mirror ${webuiOfflineCache}
    yarn --cwd webui install --offline --production --frozen-lockfile --ignore-platform --ignore-scripts --non-interactive

    yarn config set yarn-offline-mirror ${serverOfflineCache}
    yarn --cwd server install --offline --production --frozen-lockfile --ignore-platform --ignore-scripts --non-interactive
    
    patchShebangs node_modules/
    patchShebangs webui/node_modules/
    patchShebangs server/node_modules/

    runHook postConfigure
  '';

  dontWrapGApps = true;
  strictDeps = true;

  nativeBuildInputs = [
    yarn
    makeWrapper
    wrapGAppsHook3
    electron
    autoPatchelfHook
    libdrm
    sane-backends
    libXcursor
    alsa-lib
    fixup-yarn-lock
    libxkbcommon
    mesa
    nss
    libX11
    libX11.dev
    git
    webpack-cli
    esbuild
    nodejs
    pkg-config
  ];

  LD_LIBRARY_PATH = "";

  propagatedBuildInputs = [ electron ];

  buildPhase = ''

    runHook preBuild

    # for x in node_modules/esbuild; do 
    #   patchShebangs $x
    # done 

    yarn --cwd server build
    yarn --cwd webui build

    substituteInPlace server/dist/app.js \
      --replace-fail 'default:"127.0.0.1"' 'default:"0.0.0.0"'

    runHook postBuild

  '';
    
  installPhase = '' 

    mkdir -p $out/etc/${pname}
    mkdir -p $out/bin
    echo "#!${bash}/bin/bash" > $out/bin/${pname}
    echo "${electron}/bin/electron $out/etc/${pname} --dev" >> $out/bin/${pname}
    chmod +x $out/bin/${pname}
    
    chmod +w node_modules server/node_modules webui/node_modules 

    cp -r * $out/etc/${pname}
  '';


  offlineCache = fetchYarnDeps {
    yarnLock = "${localSrc}/yarn.lock";
    hash = "sha256-tFdsS2+qtY92bn0vhiPkTQBYrurr/fLERhdkMJSLq0Q=";
  };


  webuiOfflineCache = fetchYarnDeps {
    yarnLock = "${localSrc}/webui-yarn.lock";
    hash = "sha256-UrxEYvqBACu6/qfeF0JVMF4FzU8jatrt/gZj2DaHTr0=";
  };

  serverOfflineCache = fetchYarnDeps {
    yarnLock = "${localSrc}/server-yarn.lock";
    hash = "sha256-bMwvm2FglPNaVJxirblXXm3Cj6XxT7jROvM+Mpnpobo=";
  };

  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;

  # postFixup = ''
  #   makeWrapper ${electron}/bin/electron $out/bin/${pname} \
  #     --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath nativeBuildInputs}"
  # '';


  meta = with lib; {
    description = "An electron that wraps deemix-webui and lets you use the deemix-js library";
    downloadPage = "https://gitlab.com/RemixDev/deemix-gui";
    homepage = "https://gitlab.com/RemixDev/deemix-gui";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ tobz619 ];
  };
}

```
