From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: backlight-auto
Date: Mon, 18 Sep 2023 06:13:44 +0000
Message-ID: <255798.c1722807112@nixpkgs.nixlore.dev>
In-Reply-To: <255798@nixpkgs.nixlore.dev>
References: <255798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255798#issuecomment-1722807112
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib, stdenv, zig, libyuv, runCommand, unzip }:
stdenv.mkDerivation {
  pname = "backlight-auto";
  version = "0.0.1";

  src = runCommand "source" { } ''
    ${unzip}/bin/unzip -d $out ${./backlight-auto.zip}
  '';

  nativeBuildInputs = [
    zig.hook
  ];

  buildInputs = [
    libyuv
  ];
}
```

here is a package in the interim.
