From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Hydrus Network
Date: Fri, 18 Sep 2020 01:02:19 +0000
Message-ID: <96572.c694585681@nixpkgs.nixlore.dev>
In-Reply-To: <96572@nixpkgs.nixlore.dev>
References: <96572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96572#issuecomment-694585681
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case the broken python packages are connected with qt5, see #98185.
I packaged a quite complex application (python+qt5+libreoffice+vlc+gstreamer) here in #91291. Feel free to take it as inspiration. Albeit, e.g. qutebrowser might be a somewhat simpler example for python+qt5.

Basically, you should probably use `libsForQt514.callPackage` to call import the package file, and therein use `mkDerivationWith buildPythonPackage` (for libraries) or `mkDerivationWith buildPythonApplication`. If you read the respecting sections in the nixpkgs manual and especially about wrapping of qt, glib and python programs then packaging should not be too difficult anymore. You'll probably have to set something like this:

```nix
{ mkDerivationWith, python3Packages, wrapGAppsHook, … }:

mkDerivationWith python3Packages.buildPythonPackage {

…

dontWrapQtApps = true;
dontWrapGApps = true;

nativeBuildInputs = [ wrapGAppsHook ];

makeWrapperArgs = [
  "\${gappsWrapperArgs[@]}"
  "\${qtWrapperArgs[@]}"
];

postFixup = ''
    wrapPythonPrograms
'';
}
```

as I do in #91291.
