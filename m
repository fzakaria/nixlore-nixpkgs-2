From: "starzation" <starzation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Thu, 12 Oct 2023 05:34:25 +0000
Message-ID: <251795.c1758939191@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1758939191
X-GitHub-Login: starzation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mfrw vinegar 1.5.0 is release about 3 day ago. you might update this. btw this is my update, you need to add what  @YoshiRulz said:
> For 1.5.0, you'll need
> 
> ```nix
> nativeBuildInputs = [ pkg-config ];
> buildInputs = [ libGL libxkbcommon xorg.libX11 xorg.libXcursor xorg.libXfixes ];
> ```
and (maybe) add vendorHash 

```nix
{ lib
, buildGoModule
, fetchFromGitHub
, wine
, symlinkJoin
, makeWrapper
, pkg-config
, libGL
, libxkbcommon
, xorg
}:

let
  version = "1.5.0";

  unwrapped = buildGoModule rec {
    pname = "vinegar";

    inherit version;

    src = fetchFromGitHub {
      owner = "vinegarhq";
      repo = "vinegar";
      rev = "v${version}";
      hash = "sha256-lqq2Fw7ZfuB0YoNQUKvMrxEKz380EbaARKazV0C9lvw=";
    };

    vendorHash = "sha256-5aq1EYyQjUt0uvDbDs8OASByUaATK5rDTSp9g5qqubE=";

    makeFlags = [
      "PREFIX=$(out)"
      "VERSION=${version}"
    ];

    buildPhase = ''
      runHook preBuild
      make $makeFlags
      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall
      make install $makeFlags
      runHook postInstall
    '';

    nativeBuildInputs = [ pkg-config ];
    buildInputs = [ libGL libxkbcommon xorg.libX11 xorg.libXcursor xorg.libXfixes ];
  };

in
symlinkJoin {
  name = "vinegar";
  paths = [ unwrapped ];
  buildInputs = [ makeWrapper ];
  meta = with lib; {
    description = "An open-source, minimal, configurable, fast bootstrapper for running Roblox on Linux";
    homepage = "https://github.com/vinegarhq/vinegar";
    changelog = "https://github.com/vinegarhq/vinegar/releases/tag/v${version}";
    mainProgram = "vinegar";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ ];
  };
  postBuild = ''
    wrapProgram $out/bin/vinegar \
      --prefix PATH : ${lib.makeBinPath [ wine ]}
  '';
}
```
