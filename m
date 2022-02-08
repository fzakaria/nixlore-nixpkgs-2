From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request for Godot Engine nix build recipe
Date: Tue, 08 Feb 2022 14:34:47 +0000
Message-ID: <158628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158628
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm requesting a recipe to build a Godot Engine project (vanilla without any gdnative) in the format of `default.nix`. I'm sorry if I'm not on the right channel to ask for this.


## Technical details

Right now, although Godot Engine and its template does exist in nixpkgs, I still have no idea how to use the template. As far as I've seen, people would only use Godot + Nix only for setting up their dev environments.

For added context, my recipe for default.nix is as follows,

```nix
{
  # Enable support for OpenGL/Vulkan for your drivers
  nixgl ? import (fetchTarball "https://github.com/guibou/nixGL/archive/7d6bc1b21316bab6cf4a6520c2639a11c25a220e.tar.gz") { }
, # Pin the version of the nix package repository
  pkgs ? import (fetchTarball "https://github.com/nixos/nixpkgs/archive/a2968d985bf46d046f67e33c313e61d310d0885a.tar.gz") { }
}:
pkgs.stdenv.mkDerivation {
  name = "competitive-fps";

  buildInputs = [
    # Godot Engine Editor
    pkgs.godot

    # The support for OpenGL/Vulkan
    nixgl.nixGLDefault
  ];

  # Alias the godot engine to use nixGL
  shellHook = ''
    alias godot="nixGL godot -e"
  '';
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158628
