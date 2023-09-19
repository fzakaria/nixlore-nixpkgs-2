From: "tnxz" <tnxz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vmware fusion(darwin)
Date: Tue, 19 Sep 2023 06:31:43 +0000
Message-ID: <254663.c1724905183@nixpkgs.nixlore.dev>
In-Reply-To: <254663@nixpkgs.nixlore.dev>
References: <254663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254663#issuecomment-1724905183
X-GitHub-Login: tnxz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to package it with the following code but the package seems to execute some startup script after prompting for password and shows the following error

https://github.com/NixOS/nixpkgs/assets/91027295/6b519fc8-04a0-419b-ac47-877823aa1b2a
```
{ lib
, fetchurl
, stdenv
, undmg
}:

stdenv.mkDerivation rec {
  pname = "vmware-fusion";
  version = "13.0.2";
  build = "21581413";
  sourceRoot = "VMware Fusion.app";
  src = fetchurl {
    url = "https://download3.vmware.com/software/FUS-${builtins.replaceStrings ["."] [""] version}/VMware-Fusion-${version}-${build}_universal.dmg";
    sha256 = "sha256-yGtAgjuXM08gtOa0dbSI7CP68GyYbikZZbnlb3tEwEI=";
  };
  nativeBuildInputs = [ undmg ];
  dontFixup = true;
  installPhase = ''
    mkdir -p $out/Applications/VMware\ Fusion.app
    cp -R . $out/Applications/VMware\ Fusion.app
  '';
  meta = with lib; {
    description = "Create, manage, and run virtual machines";
    homepage = "https://www.vmware.com/products/fusion.html";
    license = licenses.unfree;
    platforms = platforms.darwin;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
  };
}
```
Does anyone know what am I missing here
