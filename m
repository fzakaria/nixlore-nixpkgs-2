From: "mutech" <mutech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.pop-shell can't pick "Active Hint Color"
Date: Sat, 13 Sep 2025 23:27:55 +0000
Message-ID: <256889.c3288951259@nixpkgs.nixlore.dev>
In-Reply-To: <256889@nixpkgs.nixlore.dev>
References: <256889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256889#issuecomment-3288951259
X-GitHub-Login: mutech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly done by AI, so I don't know what I'm doing, but it worked for me:
```
{ config, lib, pkgs, ... }:

{
  # Fix for Pop Shell floating window exceptions and color dialog
  # Issue: Missing GTK 3.0 typelib causes dialogs to fail
  # See: https://github.com/NixOS/nixpkgs/issues/256889
  
  nixpkgs.overlays = [
    (final: prev: {
      gnomeExtensions = prev.gnomeExtensions // {
        pop-shell = prev.gnomeExtensions.pop-shell.overrideAttrs (oldAttrs: {
          buildInputs = (oldAttrs.buildInputs or []) ++ [ 
            pkgs.gtk3 
          ];
          
          postPatch = (oldAttrs.postPatch or "") + ''
            # Ensure GTK3 typelib is available for dialog scripts
            export GI_TYPELIB_PATH="${pkgs.gtk3}/lib/girepository-1.0:$GI_TYPELIB_PATH"
          '';
          
          # Create wrapper scripts for dialog executables
          postInstall = (oldAttrs.postInstall or "") + ''
            # Create wrapper for color_dialog
            if [ -f "$out/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js" ]; then
              mv "$out/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js" \
                 "$out/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js.orig"
              cat > "$out/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js" << 'EOF'
#!/usr/bin/env bash
export GI_TYPELIB_PATH="${pkgs.gtk3}/lib/girepository-1.0:$GI_TYPELIB_PATH"
exec ${pkgs.gjs}/bin/gjs -m "$(dirname "$0")/main.js.orig" "$@"
EOF
              chmod +x "$out/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js"
            fi
            
            # Create wrapper for floating_exceptions
            if [ -f "$out/share/gnome-shell/extensions/pop-shell@system76.com/floating_exceptions/main.js" ]; then
              mv "$out/share/gnome-shell/extensions/pop-shell@system76.com/floating_exceptions/main.js" \
                 "$out/share/gnome-shell/extensions/pop-shell@system76.com/floating_exceptions/main.js.orig"
              cat > "$out/share/gnome-shell/extensions/pop-shell@system76.com/floating_exceptions/main.js" << 'EOF'
#!/usr/bin/env bash
export GI_TYPELIB_PATH="${pkgs.gtk3}/lib/girepository-1.0:$GI_TYPELIB_PATH"
exec ${pkgs.gjs}/bin/gjs -m "$(dirname "$0")/main.js.orig" "$@"
EOF
              chmod +x "$out/share/gnome-shell/extensions/pop-shell@system76.com/floating_exceptions/main.js"
            fi
          '';
          
          nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [
            pkgs.makeWrapper
          ];
        });
      };
    })
  ];
}
```
