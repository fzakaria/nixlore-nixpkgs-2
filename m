From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Sat, 27 Jun 2020 08:45:58 +0000
Message-ID: <91218.c650525004@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-650525004
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the tips of @betaboon I got this working as well under GNOME 3.36.3. The only thing needed was to wrap the google-chrome with the older `pipewire_0_2`. That was by head-ache that I was trying with the latest version of pipewire first.

I revised the derivation a bit:
google-chrome-with-pipewire/default.nix
```
{ makeWrapper, stdenv, google-chrome, pipewire }:

with builtins;

let
  binName = head (filter (n: match "^\\..*" n == null)
    (attrNames (readDir "${google-chrome}/bin")));
  pnameFromName = p: replaceStrings [ "-${p.version}" ] [ "" ] p.name;
in stdenv.mkDerivation {
  pname = "${pnameFromName google-chrome}-with-pipewire";
  inherit (google-chrome) version;

  buildInputs = [ makeWrapper ];
  buildCommand = ''
    makeWrapper \
      "${google-chrome}/bin/${binName}" \
      $out/bin/${binName} \
      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ pipewire ]} \
      --add-flags '--enable-features=WebRTCPipeWireCapturer'
  '';
}
```

and then use it like this in an overlay:
```
final: prev:

{
  google-chrome-beta-with-pipewire =
    prev.callPackage ./google-chrome-with-pipewire {
      google-chrome = final.google-chrome-beta;
      pipewire = final.pipewire_0_2;
    };
  google-chrome-dev-with-pipewire =
    prev.callPackage ./google-chrome-with-pipewire {
      google-chrome = final.google-chrome-dev;
      pipewire = final.pipewire_0_2;
    };
}
```

One interesting thing is that this works with full screen sharing, while it does not seem to work with sharing individual windows, however that works without pipewire, so might have to run with two different instances of chrome to achieve that.
