From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: boswars
Date: Sat, 08 Jul 2023 22:16:39 +0000
Message-ID: <241255.c1627530251@nixpkgs.nixlore.dev>
In-Reply-To: <241255@nixpkgs.nixlore.dev>
References: <241255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241255#issuecomment-1627530251
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial working package:

```nix
{ lib
, stdenv
, makeWrapper
, fetchpatch
, fetchFromGitea
, python3
, zlib
, libGLU
, SDL
, pkg-config
, lua5_1
, libpng
}:

stdenv.mkDerivation rec {
  pname = "boswars";
  version = "2.8";

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = pname;
    repo = pname;
    rev = "${pname}-${version}";
    hash = "sha256-UXPHDwuAoBK862slmQdWWXuu8odlpfGwe40HvUzm42c=";
  };

  patches = [
    # This patch is needed in order to build, it should be unneeded after a new release
    #
    # Since Python 2.5, stat times use floats and we require at least
    # Python 2.7. os.stat_float_times() is deprecated since Python
    # 3.1 and has been completely removed in Python 3.7.
    (fetchpatch {
    url = "https://codeberg.org/boswars/boswars/commit/5cb645f8c55b536f0027314aac9216a200315708.patch";
    hash = "sha256-FdKwH3njaZh89T7lGALx+r2yfygC1lnC1SDPJBPNAKk=";
    })
  ];

  nativeBuildInputs =
    [ makeWrapper python3 pkg-config zlib libGLU SDL lua5_1 libpng ];

  buildPhase = ''
    python make.py release
  '';

  installPhase = ''
    mkdir -p $out/bin
    mkdir -p $out/share

    # data
    install -d "$out"/share/${pname}/languages
    python make.py install_data datadir=$out/share/${pname}

    # binary
    install -Dm755 fbuild/release/${pname} $out/bin/${pname}
    wrapProgram $out/bin/${pname} --add-flags "-d $out/share/${pname}"
  '';

  meta = {
    description =
      "A futuristic real-time strategy game featuring a dynamic rate-based economy.";
    longDescription = ''
      Bos Wars is a futuristic real-time strategy game featuring a dynamic rate-based economy. Resources are continuously produced while also being consumed by creating buildings and training new units. Bos Wars aims to create a completely original and fun open source RTS game.
    '';
    homepage = "www.boswars.com";
    license = lib.licenses.gpl2;
    maintainers = with lib.maintainers; [ rampoina ];
    platforms = lib.platforms.linux;
  };
}
```
