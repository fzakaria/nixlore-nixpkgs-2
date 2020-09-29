From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gegl_0_4 fails to build on darwin blocking the gimp test in nixpkgs-20.09-darwin
Date: Tue, 29 Sep 2020 17:03:48 +0000
Message-ID: <99108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99108
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
WARNING: 'nm' does not work. Relinking will always happen on source changes.
error: nm: invalid argument --
Usage: nm [-agnopruUmxjlfAP[s segname sectname] [-] [-t format] [[-arch <arch_flag>] ...] [file ...]

[165/727] Generating Gegl-0.4.gir with a custom command
clang-7: warning: -lm: 'linker' input unused [-Wunused-command-line-argument]
clang-7: warning: -lm: 'linker' input unused [-Wunused-command-line-argument]
g-ir-scanner: link: clang -o /private/tmp/nix-build-gegl-0.4.26.drv-0/gegl-0.4.26/build/tmp-introspectcx1fbu2g/Gegl-0.4 /private/tmp/nix-build-gegl-0.4.26.drv-0/gegl-0.4.26/build/tmp-introspectcx1fbu2g/Gegl-0.4.o -L. -Wl,-rpath,. -L/private/tmp/nix-build-gegl-0.4.26.drv-0/gegl-0.4.26/build/gegl -Wl,-rpath,/private/tmp/nix-build-gegl-0.4.26.drv-0/gegl-0.4.26/build/gegl -L/nix/store/vrfcl5r2hqsp22gq85srmw0drdwaxkb8-babl-0.1.80/lib -Wl,-rpath,/nix/store/vrfcl5r2hqsp22gq85srmw0drdwaxkb8-babl-0.1.80/lib -L/nix/store/vnr4dw52bb5r529jiqda6wdqq0cabzj0-glib-2.64.5/lib -Wl,-rpath,/nix/store/vnr4dw52bb5r529jiqda6wdqq0cabzj0-glib-2.64.5/lib -L/nix/store/79sfhc2gg7y0l6k4xaaclmzj0q7r5s3d-gobject-introspection-1.64.1/lib -Wl,-rpath,/nix/store/79sfhc2gg7y0l6k4xaaclmzj0q7r5s3d-gobject-introspection-1.64.1/lib -lgegl-0.4 -lbabl-0.1 -lglib-2.0 -lgio-2.0 -lgobject-2.0 -lm -lgmodule-2.0 -lgirepository-1.0 -L/nix/store/vnr4dw52bb5r529jiqda6wdqq0cabzj0-glib-2.64.5/lib -lgio-2.0 -lgobject-2.0 -lgmodule-2.0 -lglib-2.0
[167/727] Generating gegl-0.4.vapi with a custom command
FAILED: gegl/gegl-0.4.vapi 
/nix/store/zz3np2x4mp6cas29aqv00xcb5lkkhqia-vala-0.48.7/bin/vapigen --quiet --library=gegl-0.4 --directory=/private/tmp/nix-build-gegl-0.4.26.drv-0/gegl-0.4.26/build/gegl --metadatadir=. --metadatadir=/private/tmp/nix-build-gegl-0.4.26.drv-0/gegl-0.4.26/gegl /private/tmp/nix-build-gegl-0.4.26.drv-0/gegl-0.4.26/build/gegl/Gegl-0.4.gir
Gegl-0.4.gir:7855.7-7855.60: warning: Signal `Gegl.Node.progress' conflicts with method of the same name
Gegl-0.4.gir:1770.59-1770.59: error: The symbol `Babl' could not be found
Gegl-0.4.gir:2810.57-2810.57: error: The symbol `Babl' could not be found
Gegl-0.4.gir:12176.55-12176.55: error: The symbol `Babl' could not be found
Gegl-0.4.gir:12180.57-12180.57: error: The symbol `Babl' could not be found
ninja: build stopped: subcommand failed.
```
gegl build: https://hydra.nixos.org/build/127967622
gimp build: https://hydra.nixos.org/build/127967748
nixpkgs-20.09-darwin: https://hydra.nixos.org/job/nixpkgs/nixpkgs-20.09-darwin/darwin-tested#tabs-constituents

cc @jtojnar

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gegl_0_4 gimp
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99108
