From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: HyperHDR
Date: Tue, 03 Oct 2023 13:20:52 +0000
Message-ID: <258617.c1744967204@nixpkgs.nixlore.dev>
In-Reply-To: <258617@nixpkgs.nixlore.dev>
References: <258617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258617#issuecomment-1744967204
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could do this to not have to fetch submodules
```
let
  mdns-src = fetchFromGitHub {
    owner = "mjansson";
    repo = "mdns";
    rev = "1727be0602941a714cb6048a737f0584b1cebf3c";
    hash = "sha256-2uv+Ibnbl6hsdjFqPhcHXbv+nIEIT4+tgtwGndpZCqo=";
  };
in
...
```
```
  postPatch = ''
    rmdir dependencies/external/*
    cp -r --no-preserve=all ${mdns-src} dependencies/external/mdns
  '';
```

Another submodule was `qmqtt`, which was not that hard to package:
```nix
{ lib
, mkDerivation
, fetchFromGitHub
, cmake
, qtbase
}:

mkDerivation rec {
  pname = "qmqtt";
  version = "1.0.3";

  src = fetchFromGitHub {
    owner = "emqx";
    repo = "qmqtt";
    rev = "refs/tags/v${version}";
    hash = "sha256-JLGwEF5e/IKzPzCQBzB710REGWbc/MW+r5AHmyYUkUI=";
  };

  nativeBuildInputs = [ cmake ];
}
```

You could also try to package `mdns` and patch the cmake files, but I didn't go that far.

I couldn't test any of the packages, lacking the needed hardware.
