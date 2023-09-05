From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Nextcloud Talk Desktop
Date: Tue, 05 Sep 2023 23:29:18 +0000
Message-ID: <253243.c1707438202@nixpkgs.nixlore.dev>
In-Reply-To: <253243@nixpkgs.nixlore.dev>
References: <253243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253243#issuecomment-1707438202
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten this most the way there however am now just getting a core dump. If anyone else wants to champion this. My current derivation looks like:

```
{ lib
, stdenv
, fetchzip
, autoPatchelfHook

, nss
, cairo
, xorg
, libxkbcommon
, alsa-lib
, at-spi2-core
, mesa
, pango
, libdrm
, vivaldi-ffmpeg-codecs
, gtk3
}:

stdenv.mkDerivation rec {
  pname = "talk-desktop";
  version = "0.10.0";

  src = fetchzip {
    url = "https://github.com/nextcloud-releases/talk-desktop/releases/download/v${version}/Nextcloud.Talk-linux-x64-${version}.zip";
    hash = "sha256-s4lvtNYtLGqfIrdHv/tJHXGXM6HUSKfMa9RzqElglBE=";
    stripRoot = false;
  };

  nativeBuildInputs = [ autoPatchelfHook ];

  buildInputs = [
    nss cairo alsa-lib at-spi2-core pango libdrm libxkbcommon gtk3 vivaldi-ffmpeg-codecs mesa
    (with xorg; [libX11 libXcomposite libXdamage libXrandr libXfixes libXcursor])
  ];

  preInstall = ''
    mkdir -p $out/bin
  '';

  installPhase = ''
    runHook preInstall

    install -m755 Nextcloud\ Talk-linux-x64/Nextcloud\ Talk $out/bin/

    runHook postInstall
  '';

  meta = with lib; {
    description = "Nextcloud Talk Desktop Client Preview";
    homepage = "https://github.com/nextcloud/talk-desktop";
    changelog = "https://github.com/nextcloud/talk-desktop/blob/${version}/CHANGELOG.md";
    license = licenses.agpl3Only;
    maintainers = with maintainers; [ kashw2 ];
  };
}
```
