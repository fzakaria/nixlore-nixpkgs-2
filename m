From: "fischman" <fischman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add package for camset (v4l2-ctl GUI)
Date: Wed, 16 Oct 2024 05:13:23 +0000
Message-ID: <205100.c2415749345@nixpkgs.nixlore.dev>
In-Reply-To: <205100@nixpkgs.nixlore.dev>
References: <205100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205100#issuecomment-2415749345
X-GitHub-Login: fischman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS & Nix n00b here. Found this issue while looking for prior art and ended up writing the below when I didn't find any :)
```nix
#!/usr/bin/env -S nix-shell # -*- mode: Nix; compile-command: "camset"; -*-
#! nix-shell camset

# Nix wrapper for https://github.com/azeam/camset.

{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell rec {
  libInputs = with pkgs; [
    cairo
    glib
    gobject-introspection
    libGL
    stdenv.cc.cc.lib
    v4l-utils
  ];

  nativeBuildInputs = with pkgs; [ wrapGAppsHook gobject-introspection ];
  
  buildInputs = with pkgs; [
    ninja
    pkg-config
    python3
    (python3.withPackages (ps: with ps; [ virtualenv pip ]))
  ] ++ libInputs;

  shellHook = ''
    set -eu

    VENV=~/.venvs/camset

    SOURCE_DATE_EPOCH=$(date +%s) # Allow the use of wheels.
    export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath libInputs}"

    [[ -d $VENV ]] || virtualenv $VENV
    set -h && . $VENV/bin/activate && set +h # Re-enable bash command-hashing to prevent the `hash -r` inside activate from erroring out.

    pip install -q camset
    exec camset
    '';
}
```
