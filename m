From: "tewkanz" <tewkanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opentabletdriver package crashes due to missing GSettings schema path
Date: Mon, 01 Aug 2022 22:48:53 +0000
Message-ID: <184652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184652
X-GitHub-Login: tewkanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you install the opentabletdriver package, then click the Load Settings menu option, the application crashes trying to find the GSettings for the file picker.

I'm pretty new to nix, so I don't know if maybe I'm missing some configuration? :)

### Steps To Reproduce
Steps to reproduce the behavior:
1. ``nix-shell -p opentabletdriver``
2. ``otd-gui``
3. Click File => Load Settings
4. ``(OpenTabletDriver.UX.Gtk:118957): GLib-GIO-ERROR **: 17:47:44.092: No GSettings schemas are installed on the system
Aborted (core dumped)``

### Expected behavior
The file picker opens.

### Additional context
I was able to fix this with the following overlay
```nix
(self: super: {
    opentabletdriver = super.opentabletdriver.overrideAttrs (old: {
        nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.gtk3 ];
        preFixup = (old.preFixup or "") + ''
            makeWrapperArgs+=("--prefix XDG_DATA_DIRS: \"$GSETTINGS_SCHEMAS_PATH");
            '';
    });
})
```

### Notify maintainers
@thiagokokada 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.2099.1e5d0fbd82f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184652
