From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: selectdefaultapplication
Date: Tue, 24 May 2022 09:08:24 +0000
Message-ID: <174133.c1135614896@nixpkgs.nixlore.dev>
In-Reply-To: <174133@nixpkgs.nixlore.dev>
References: <174133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174133#issuecomment-1135614896
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try using this in an overlay, use `self.libsForQt5.callPackage`.
```nix
{ lib, mkDerivation, fetchFromGitHub, qmake, qtbase }:

mkDerivation rec {
  pname = "selectdefaultapplication";
  version = "unstable-2021-08-12";

  src = fetchFromGitHub {
    owner  = "sandsmark";
    repo   = "selectdefaultapplication";
    rev    = "c752df6ba8caceeef54bcf6527f1bccc2ca8202a";
    hash   = "sha256-C/70xpt6RoQNIlAjSJhOCyheolK4Xp6RiSZmeqMP4fw=";
  };

  nativeBuildInputs = [ qmake ];

  buildInputs = [ qtbase ];

  installPhase = ''
    mkdir -p $out/bin
    mv ./selectdefaultapplication $out/bin
  '';

  meta = with lib; {
    homepage = "https://github.com/sandsmark/selectdefaultapplication";
    description = "an ugly hack to be able to select default applications in linux in a better way";
    license = licenses.gpl2;
    platforms = platforms.linux;
  };
}
```
