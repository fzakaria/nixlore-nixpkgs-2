From: "xieby1" <xieby1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kaleido
Date: Mon, 15 Jan 2024 10:19:43 +0000
Message-ID: <195960.c1891807136@nixpkgs.nixlore.dev>
In-Reply-To: <195960@nixpkgs.nixlore.dev>
References: <195960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195960#issuecomment-1891807136
X-GitHub-Login: xieby1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to use plotly.py on NixOS and have encountered the kaleido problem.
Following [KMIJPH](https://github.com/KMIJPH)'s suggestion, I hastily packaged the kaleido wheel.

I tested a simple plotly script to export a PDF, and it worked😺.
I haven't conducted further investigation yet;
perhaps when I completely migrate from matplotlib to plotly, I will conduct more tests.
If anyone wants to investigate more, feel free to use the following snippets.

Below is the kaleido wheel package `kaleido.nix`:
```nix
{ buildPythonPackage
, lib
, nss
, nspr
, expat
, fetchPypi
}:
let
  rpath = lib.makeLibraryPath [
    nss
    nspr
    expat
  ];
in buildPythonPackage rec {
  pname = "kaleido";
  version = "0.2.1";
  format = "wheel";
  src = fetchPypi {
    inherit pname version format;
    platform = "manylinux1_x86_64";
    hash = "sha256-qiHPG/HHj4+lCp99ReEAPDh709b+CnZ8+780S5W9w6g=";
  };
  doCheck = false;
  postFixup = ''
    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
      patchelf --set-rpath ${rpath}:$out/lib/x86_64-linux-gnu $file || true
    done
    sed -i 's,#!/bin/bash,#!/usr/bin/env bash,' $out/lib/python3.11/site-packages/kaleido/executable/kaleido
  '';
}
```
The nix-shell script to run the simple plotly test shell.nix:
```nix
let
  pkgs = import <nixpkgs> {};
  kaleido = pkgs.python3Packages.callPackage ./kaleido.nix {};
in pkgs.mkShell {
  packages = with pkgs; [
    python3
    pkgs.python3Packages.plotly
    pkgs.python3Packages.pandas
    pkgs.python3Packages.packaging
    kaleido
  ];
}
```
And here is the simple plotly test `plot.py` script, which exports a PDF:
```python
#!/usr/bin/env python3
import plotly.graph_objects as go
# https://github.com/plotly/plotly.py/issues/3469
import plotly.io as pio   
pio.kaleido.scope.mathjax = None

fig = go.Figure(
    data = [go.Bar(x=[1,2,3,4], y=[1,3,1,4])],
    layout=go.Layout(title=go.layout.Title(text="A Fig by a graph_objects")),
)
fig.write_image("./graph_objects.pdf")
```
