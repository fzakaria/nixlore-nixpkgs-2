From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipperscreen: init at 0.3.2
Date: Tue, 16 May 2023 05:42:33 +0000
Message-ID: <227389.c1549022088@nixpkgs.nixlore.dev>
In-Reply-To: <227389@nixpkgs.nixlore.dev>
References: <227389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227389#issuecomment-1549022088
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, here's a working unpolished version without the need for patching or double-gappsWrapping
```nix
{ python3, fetchFromGitHub, wrapGAppsHook }: 
with python3.pkgs; buildPythonApplication {
  pname = "klipper-screen";
  version = "0.3.1";
  format = "other";

  src = fetchFromGitHub
    {
      owner = "jordanruthe";
      repo = "KlipperScreen";
      rev = "a77148b6036c196bff86dcab4705341b3e8aa0b8";
      sha256 = "0VZ8f+b3hUjU5AUK2NJmfyzScb3M1c++PuraZk8wRAs=";
    };

  buildInputs = [
    wrapGAppsHook
  ];

  pythonPath = [
    jinja2
    netifaces
    requests
    websocket-client
    pycairo
    pygobject3
    mpv
    six
    dbus-python
  ];

  dontWrapGApps = true;

  preFixup = ''
    mkdir -p $out/bin
    cp -r . $out/dist
    gappsWrapperArgs+=(--set PYTHONPATH "$PYTHONPATH")
    wrapGApp $out/dist/screen.py
    ln -s $out/dist/screen.py $out/bin/klipper-screen
  '';

}
```
