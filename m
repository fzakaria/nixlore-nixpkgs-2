From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parsec
Date: Sun, 16 Aug 2020 13:19:54 +0000
Message-ID: <95160.c674525916@nixpkgs.nixlore.dev>
In-Reply-To: <95160@nixpkgs.nixlore.dev>
References: <95160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95160#issuecomment-674525916
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a WIP derivation for this, however `parsecd` seems to fail with exit code 2.
```nix
{ stdenv
, fetchurl
, dpkg
, autoPatchelfHook
, libglvnd
, libX11
}:

stdenv.mkDerivation rec {
  pname = "parsec";
  version = "1.0"; # Can't seem to find versioning upstream?

  src = fetchurl {
    url = "https://builds.parsecgaming.com/package/parsec-linux.deb"; # Can't seem to find a link to a specific version, hopefully this wont change invalidating the derivation.
    sha256 = "1hfdzjd8qiksv336m4s4ban004vhv00cv2j461gc6zrp37s0fwhc";
  };

  unpackPhase = "dpkg-deb -x ${src} .";

  nativeBuildInputs = [ dpkg autoPatchelfHook ];
  buildInputs = [ stdenv.cc.cc.lib libglvnd libX11 ];

  installPhase = ''
    mkdir $out
    cp -r ./usr/* $out
  '';

  meta = with stdenv.lib; {
    homepage = "https://parsecgaming.com/";
    description = "Remote streaming service client";
    license = licenses.unfree;
    maintainers = with maintainers; [ ivar ];
    platforms = platforms.linux;
  };
}
```
