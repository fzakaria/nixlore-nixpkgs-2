From: "Melechtna" <Melechtna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: surfshark-vpn-gui
Date: Tue, 01 Aug 2023 16:07:28 +0000
Message-ID: <238907.c1660635877@nixpkgs.nixlore.dev>
In-Reply-To: <238907@nixpkgs.nixlore.dev>
References: <238907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238907#issuecomment-1660635877
X-GitHub-Login: Melechtna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone ahead and cleaned up everything, but the problem still remains that electron seems to be the thing tripping up.

```
{ lib
, stdenv
, fetchurl
, coreutils
, procps
, zsh
, which
, iputils
, autoPatchelfHook
, dpkg
, glibc
, alsa-lib
, gtk3
, nss
, mesa
, nspr
}:

stdenv.mkDerivation rec {
  pname = "surfshark";
  version = "1.5.2-1921";

  src = fetchurl {
    url = "https://ocean.surfshark.com/debian/pool/main/s/surfshark/surfshark_${version}_amd64.deb";
    sha256 = "sha256-vNX7/nKKrbAPkiHs91dMTORzwSWxKLJRg/we9MSYr7o=";
  };

# This bit is the systemd script, but it doesn't work here and needs its own service nix
#  systemd.services.surfsharkd2 = {
#    enable = true;
#    descriptions = "Surfshark Daemon2";
#    serviceConfig = {
#    ExecStart = "/opt/Surfshark/resources/dist/resources/surfsharkd2.js";
#    Restart="on-failure";
#    RestartSec=5;
#    IPAddressDeny="any";
#    RestrictRealtime=true;
#    ProtectKernelTunables=true;
#    ProtectSystem="full";
#    RestrictSUIDSGID=true;
#    };
#    wantedBy = [ "default.target" ];
#  };

  dontConfigure = true;
  dontBuild = true;

  nativeBuildInputs = [ autoPatchelfHook dpkg ];

  unpackPhase = ''
    mkdir $out
    dpkg-deb -R $src $out
  '';

  buildInputs = [ glibc alsa-lib gtk3 nss mesa nspr coreutils ];

  meta = with lib; {
    description = "Surfshar VPN CLI";
    homepage = "https://surfshark.com";
    license = licenses.unfree;
    maintainers = [ "binh" ];
    platforms = [ "x86_64-linux" ];
  };
}
```

I haven't gone through and removed the unnecessary files, however, between the previous attempts and this one, if one could apply the systemd service and get coreutils working properly, it SHOULD work, but I'm unsure what else to try. I get the same id, which, ps can't be found issue.
