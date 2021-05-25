From: "Kmeakin" <Kmeakin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runelite cannot enable GPU plugin (AMD hardware?)
Date: Tue, 25 May 2021 14:35:52 +0000
Message-ID: <123827.c847923787@nixpkgs.nixlore.dev>
In-Reply-To: <123827@nixpkgs.nixlore.dev>
References: <123827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123827#issuecomment-847923787
X-GitHub-Login: Kmeakin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, there was a syntax error

```nix
{ stdenv, lib, pkgs, ... }:

stdenv.mkDerivation rec {
  pname = "runelite";
  version = "2.1.5";

  jar = pkgs.fetchurl {
    url = "https://github.com/runelite/launcher/releases/download/${version}/RuneLite.jar";
    sha256 = "4BX188QIjIFTxng2ktqlKn7AqQ9tdBcKWmgOj/5yd10=";
  };

  icon = pkgs.fetchurl {
    url = "https://github.com/runelite/launcher/raw/${version}/appimage/runelite.png";
    sha256 = "04fcjm7p546gr82g0jbh497j7rnh70lrvas0k171bff4v3knrjw1";
  };

  # The `.so` files provided by these two jars aren't detected by RuneLite for some reason, so we have to provide them manually
  jogl = pkgs.fetchurl {
    url = "https://repo.runelite.net/net/runelite/jogl/jogl-all/2.4.0-rc-20200429/jogl-all-2.4.0-rc-20200429-natives-linux-amd64.jar";
    sha256 = "S60qxyWY9RfyhLFygn/OxZFWnc8qVRtTFdWMbdu+2U0=";
  };
  gluegen = pkgs.fetchurl {
    url = "https://repo.runelite.net/net/runelite/gluegen/gluegen-rt/2.4.0-rc-20200429/gluegen-rt-2.4.0-rc-20200429-natives-linux-amd64.jar";
    sha256 = "eF8S5sQkJFDtW8rcVBKIyeyKm5Ze5rXK5r/yosZcHjU=";
  };
  dontUnpack = true;

  nativeBuildInputs = with pkgs; [ makeWrapper unzip ];
  installPhase = ''
    mkdir -p $out/share/runelite
    mkdir -p $out/share/applications
    mkdir -p $out/natives

    ${pkgs.unzip}/bin/unzip ${jogl}    'natives/*' -d $out
    ${pkgs.unzip}/bin/unzip ${gluegen} 'natives/*' -d $out

    ln -s ${jar} $out/share/runelite/RuneLite.jar

    # Cant use `makeDesktopItem` because we want to refer to `$out/bin/runelite`
    # Also heredocs dont seem to be working
    echo "[Desktop Entry]" > $out/share/applications/RuneLite.desktop
    echo "Type=Application" >> $out/share/applications/RuneLite.desktop
    echo "Exec=$out/bin/runelite" >> $out/share/applications/RuneLite.desktop
    echo "Terminal=false" >> $out/share/applications/RuneLite.desktop
    echo "Name=RuneLite" >> $out/share/applications/RuneLite.desktop
    echo "Icon=${icon}" >> $out/share/applications/RuneLite.desktop
    echo "Comment=Open source Old School RuneScape client" >> $out/share/applications/RuneLite.desktop
    echo "GenericName=Oldschool Runescape" >> $out/share/applications/RuneLite.desktop
    echo "Categories=Game" >> $out/share/applications/RuneLite.desktop
 
    # RuneLite looks for `.so` files in $PWD/natives, so ensure that we set the PWD to the right place
    makeWrapper ${pkgs.jre}/bin/java $out/bin/runelite \
      --run "cd $out" \
      --prefix LD_LIBRARY_PATH : "${pkgs.xorg.libXxf86vm}/lib" \
      --add-flags "-jar $out/share/runelite/RuneLite.jar"
  '';

  meta = with lib; {
    description = "Open source Old School RuneScape client";
    homepage = "https://runelite.net/";
    license = licenses.bsd2;
    maintainers = with maintainers; [ kmeakin ];
    platforms = [ "x86_64-linux" ];
  };
}
```
