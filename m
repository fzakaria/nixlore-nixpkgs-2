From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Sun, 24 Sep 2023 22:00:48 +0000
Message-ID: <237978.c1732679496@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1732679496
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Codium does not start anymore with wayland-flags and latest update (landed in unstable):
```
❯ /nix/store/b4rcklmqwzv966z50d73r53fqfbgxfbp-vscodium-1.82.2.23257/lib/vscode/codium --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
[main 2023-09-24T21:49:10.686Z] update#setState disabled
[main 2023-09-24T21:49:10.686Z] update#ctor - updates are disabled as there is no update URL
zsh: segmentation fault (core dumped)   --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations
```

My Solution (nixpkgs.overlays):
```nix
# Fixes random crashes on wayland by not using NIXOS_OZONE_WL and resulting flags (https://github.com/NixOS/nixpkgs/issues/237978)
# Source: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/vscode/generic.nix#L121
vscodium = super.vscodium.overrideAttrs (_: {
  preFixup = ''
    gappsWrapperArgs+=(
      # Add gio to PATH so that moving files to the trash works when not using a desktop environment
      --prefix PATH : ${super.glib.bin}/bin
      # --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
      # --add-flags $\{lib.escapeShellArg commandLineArgs}
    )
  '';
});
```
commandLineArgs is currently an empty string so it should not have side-effect atm.
