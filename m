From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pomotroid - Simple and visually-pleasing Pomodoro timer.
Date: Mon, 25 Oct 2021 03:08:18 +0000
Message-ID: <131264.c950485622@nixpkgs.nixlore.dev>
In-Reply-To: <131264@nixpkgs.nixlore.dev>
References: <131264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131264#issuecomment-950485622
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been trying to work on this one. I'm having the following issues:

- Can't build from source because of a dependency
- Although the tarball builds fine, I just get a blue window
![image](https://user-images.githubusercontent.com/8378365/138628963-915906b1-7b99-4086-950b-3fb0216b1b97.png)

Not sure what to do in this case, so here is what I have done so far in case someone wants to tackle it:
```
{ stdenv, lib, fetchurl, makeWrapper, electron_12 }:

let
  electron = electron_12;

in stdenv.mkDerivation rec {
  pname = "pomotroid";
  version = "0.13.0";

  src = fetchurl {
    url = "https://github.com/Splode/pomotroid/releases/download/v${version}/${pname}-${version}-linux.tar.gz";
    name = "pomotroid-${version}.tar.gz";
    sha256 = "sha256-AwpVnvwWQd/cgmZvtr5NprnLyeXz6ym4Fywc808tcSc=";
  };

  nativeBuildInputs = [
    makeWrapper
  ];

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/opt/pomotroid $out/share/pomotroid

    cp -r ./ $out/opt/pomotroid
    mv $out/opt/pomotroid/{locales,resources} $out/share/pomotroid

    makeWrapper ${electron}/bin/electron \
      $out/bin/pomotroid \
      --add-flags $out/share/pomotroid/resources/app.asar

    runHook postInstall
  '';

  meta = with lib; {
    description = "Simple and visually-pleasing Pomodoro timer ";
    homepage = "splode.github.io/pomotroid";
    license = licenses.mit;
    maintainers = with maintainers; [ wolfangaukang ];
    platforms = [ "x86_64-linux" ];
  };
}
```
