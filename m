From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Sun, 28 Jan 2024 21:46:11 +0000
Message-ID: <112046.c1913731808@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-1913731808
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haizaar I have been trying it sporadically. The wall I'm facing is regarding the [bundling process](https://github.com/aclap-dev/vdhcoapp/blob/085338f4da9f93f332472b4dda84a35b7f6cc508/build.sh#L309). If I skip it, I don't see anything useful to add to the output, but if I try to bundle it, I get a `missing /lib` issue. I was able to figure out the rest though:

```
{ lib
, stdenvNoCC
, fetchFromGitHub
, buildNpmPackage
, fetchurl
, yq-go
, nodejs #Using nodejs-slim_18
, esbuild
, ejs
, vercel-pkg
}:

let
  pname = "vdhcoapp";
  version = "2.0.14";
  ffmpeg-version = "2.0.3";

  platforms = {
    x86_64-linux = "linux-x86_64";
  };
  platform = platforms.${stdenvNoCC.system};

  src = fetchFromGitHub {
    owner = "aclap-dev";
    repo = "vdhcoapp";
    rev = "v${version}";
    hash = "sha256-//GO7zGWJ3Epo4rGYc/+WJvUi9pd2tpCBQEkfvDYC00=";
  };

  app = buildNpmPackage {
    pname = "vdhcoapp-app";
    inherit version src;
    sourceRoot = "${src.name}/app";
    npmDepsHash = "sha256-E032U2XZdyTER6ROkBosOTn7bweDXHl8voC3BQEz8Wg=";
    dontNpmBuild = true;
    installPhase = ''
      cp -r . "$out"
    '';
  };

  ffmpeg-static-builder = fetchurl {
    url = "https://github.com/aclap-dev/ffmpeg-static-builder/releases/download/v${ffmpeg-version}/ffmpeg-${ffmpeg-version}-${platform}.tar.bz2";
    hash = "sha256-Gxr8oJKNfYH9jDinWidjjVOys4bxFJkXLXAGV6/i8XM=";
  };

in stdenvNoCC.mkDerivation (finalAttrs: {
  inherit pname version src;

  nativeBuildInputs = [
    yq-go
    nodejs
    esbuild
    ejs
    vercel-pkg
  ];

  patches = [
    # Basically adds a `set -x` to the build script, mostly to troubleshoot
    ./debug.patch
  ];

  postPatch = ''
    rm -r app
    cp -r ${app} app
    chmod +w app

    patchShebangs ./build.sh

    mkdir dist
    tar xf ${ffmpeg-static-builder} -C dist
    mv dist/ffmpeg{,-${ffmpeg-version}}-${platform}
  '';

  buildPhase = ''
    ./build.sh --skip-bundling --skip-packaging --target ${platform}
  '';

  installPhase = ''
    ls dist/linux/x86_64 # Will only show ffmpeg stuff
    # ...
    exit 1
  '';
  
})
```

Another option would be finding a way to replace the usage of `vercel-pkg` with something else to build the `bundled.js` file that is generated during the bundling process.
