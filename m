From: "r17x" <r17x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Tue, 26 Nov 2024 06:30:29 +0000
Message-ID: <209794.c2499772919@nixpkgs.nixlore.dev>
In-Reply-To: <209794@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#issuecomment-2499772919
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NetaliDev Don't worries. Let's make it build from source. 

```nix
{
  lib,
  fetchFromGitHub,
  buildGoModule,
  wails,
  pkg-config,
  autoPatchelfHook,
}:

let
  version = "2.1.7-beta";
  src = fetchFromGitHub {
    owner = "matryer";
    repo = "xbar";
    rev = "v${version}";
    sha256 = "sha256-RiTJgMqj5CRykvLCsqdioP8iB+aO8BQMm71KQ3WB75k=";
  };

in

buildGoModule {
  name = "xbar";
  pname = "xbar";

  inherit src;
  vendorHash = null;
  modRoot = "app";
  goDeps = src + "/app/go.sum";

  nativeBuildInputs = [
    wails
    pkg-config
    autoPatchelfHook
  ];

  patchPhase = ''
    echo -n "v${version}" > .version
  '';

  buildPhase = ''
    runHook preBuild
    wails build -m -s -trimpath -skipbindings  -o xbar
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/Applications
    cp -R $out/xbar $out/Applications/xbar.app

    runHook postInstall
  '';

  meta = {
    description = "Put the output from any script or program into your macOS Menu Bar (the BitBar reboot)";
    homepage = "https://xbarapp.com/";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    maintainers = with lib.maintainers; [ r17x ];
    license = lib.licenses.mit;
  };
}
```

Anyway, I have try to build from source, got an error with `buildGoModule`. I think, I missed something

```log
       >                To ignore the vendor directory, use -mod=readonly or -mod=mod.
       >                 To sync the vendor directory, run:
       >                     go mod vendor

```
