From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging request] OpenDrop
Date: Mon, 22 Nov 2021 20:10:55 +0000
Message-ID: <146777.c975879234@nixpkgs.nixlore.dev>
In-Reply-To: <146777@nixpkgs.nixlore.dev>
References: <146777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146777#issuecomment-975879234
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dependency [owl](https://github.com/seemoo-lab/owl) also would have to be packaged.

Here you go:

```
{ stdenv, lib, fetchFromGitHub, cmake, libev, libnl, libpcap }:

stdenv.mkDerivation rec {
  pname = "owl";
  version = "unstable-2020-12-19";

  src = fetchFromGitHub {
    owner = "seemoo-lab";
    repo = "owl";
    rev = "fb09463f6a3d175c125165b89ec39a25b33e14b1";
    sha256 = "sha256-QSwCxpqp9CyB/MPstgtYr73/STHbcljiCpozhzgzAvA=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [ cmake ];
  buildInputs = [ libev libnl libpcap ];
}
```

This one covers the dependencies listed (`libnl` is Linux specific). I haven't tested it yet though (in the functionality part, using the -i flag).
