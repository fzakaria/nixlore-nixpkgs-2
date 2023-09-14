From: "Giraffe1966" <Giraffe1966@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Thu, 14 Sep 2023 23:45:30 +0000
Message-ID: <251795.c1720292357@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1720292357
X-GitHub-Login: Giraffe1966
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mfrw I was able to test it on my machine. It seems that the desktop files were not properly installed, so I was unable to launch Roblox from the browser. Multi-instance mode was also broken, as it seems that vinegar has a windows executable that it requires to be present for this feature to work. This executable is built by vinegar's Makefile, but it wasn't being built by nix. I made some changes that seem to have fixed these issues:
```nix
{ lib
, buildGoModule
, fetchFromGitHub
, wine
, symlinkJoin
, makeWrapper
}:

let
  version = "1.4.2";

  unwrapped = buildGoModule rec {
    pname = "vinegar";

    inherit version;

    src = fetchFromGitHub {
      owner = "vinegarhq";
      repo = "vinegar";
      rev = "v${version}";
      hash = "sha256-K/jxCBOcmGb5uU8F/XV5Gz0R8ZsBqKzLde3d2tKbnwA=";
    };

    vendorHash = null;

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
Of note is that I have updated the vinegar version. In my very quick testing, I couldn't seem to get multi-instance support working with 1.4.1, so I updated it and it worked.
