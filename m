From: "adamzwakk" <adamzwakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Vuescan
Date: Sat, 05 Jul 2025 01:09:04 +0000
Message-ID: <217996.c3037555319@nixpkgs.nixlore.dev>
In-Reply-To: <217996@nixpkgs.nixlore.dev>
References: <217996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217996#issuecomment-3037555319
X-GitHub-Login: adamzwakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RobbieJennings Thanks so much! Changing to use the gt-x820 with your example seems to have done it!

```
{ lib, stdenv, fetchurl, autoPatchelfHook, rpm, cpio }:

let
  pname = "epson-v-600-plugin";
  version = "2.30.4";
in stdenv.mkDerivation rec {
  name = "${pname}-${version}";

  src = fetchurl {
    urls = [
      "https://download2.ebz.epson.net/iscan/plugin/gt-x820/rpm/x64/iscan-gt-x820-bundle-2.30.4.x64.rpm.tar.gz"
    ];
    sha256 = "sha256-Y2R9rGjia/7lvXUQjMak3w/duEU6HjusLWPep9tRi+4=";
  };

  nativeBuildInputs = [ autoPatchelfHook rpm ];

  installPhase = ''
    cd plugins
    ${rpm}/bin/rpm2cpio iscan-plugin-gt-x820-*.x86_64.rpm | ${cpio}/bin/cpio -idmv
    mkdir -p $out/share
    mkdir -p $out/lib
    cp -r usr/share/* $out/share
    cp -r usr/lib64/* $out/lib
  '';

  meta = with lib; {
    homepage = "https://download.ebz.epson.net/dsc/search/01/search/searchModule";
    description = "plugin files for epson perfection v600 scanner";
    license = licenses.epson;
    platforms = platforms.linux;
  };
}
```

Everything else is basically the same with just renaming some references to this file. I've done a test scan and seems good! I really only used distrobox for this so now I can just remove the container. Thanks again!
