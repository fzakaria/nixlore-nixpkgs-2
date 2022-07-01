From: "moncheeta" <moncheeta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to get Ly to work
Date: Fri, 01 Jul 2022 17:18:44 +0000
Message-ID: <179825.c1172560088@nixpkgs.nixlore.dev>
In-Reply-To: <179825@nixpkgs.nixlore.dev>
References: <179825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179825#issuecomment-1172560088
X-GitHub-Login: moncheeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried writing my own ``default.nix`` which doesn't fully work:
```nix
let 
  pkgs = import <nixpkgs> {};
in

with pkgs;
stdenv.mkDerivation rec {
  pname = "ly";
  version = "v0.5.0";

  src = fetchFromGitHub {
    owner = "fairyglade";
    repo = "ly";
    rev = "3556e39374b61c923036aa8c06aa3d84399534cf";
    sha256 = "KWoo+neKeQHz4RzkloUVCrQOMiZpV1c4NpwYDRt605Q=";
    fetchSubmodules = true;
  };

  buildInputs = [ linux-pam xorg.libxcb.dev git ];
  makeFlags = [ "FLAGS=-Wno-error" ];

  buildPhase = ''
    make
  '';

  installPhase = ''
    # binary
    mkdir -p $out/bin
    cp bin/ly $out/bin
    # config
    mkdir -p $out/etc/ly
    cp res/config.ini $out/etc/ly
    cp res/wsetup.sh $out/etc/ly
    cp res/xsetup.sh $out/etc/ly
    mkdir $out/etc/ly/lang
    cp -r res/lang $out/etc/ly/lang
    # pam
    mkdir -p $out/etc/pam.d
    cp res/pam.d/ly $out/etc/pam.d
    chmod 644 $out/etc/pam.d/ly
    # service
    mkdir -p $out/usr/lib/systemd/system
    cp res/ly.service $out/usr/lib/systemd/system
    chmod 644 $out/usr/lib/systemd/system/ly.service
  '';

  meta = with lib; {
    description = "TUI display manager";
    license = licenses.wtfpl;
    homepage = "https://github.com/fairyglade/ly";
  };
}
```
