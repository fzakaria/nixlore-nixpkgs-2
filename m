From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vivaldi does not enable "Hardware acceleration" and WebGL.
Date: Fri, 02 Dec 2022 13:56:48 +0000
Message-ID: <204109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204109
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Vivaldi does not enable "Hardware acceleration" and WebGL.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build vivaldi & Launch vivaldi

Additional-1 steps to reproduce the behavaior:
1. Build vivaldi
2. Launch vivaldi with options.
```
$ vivaldi --ignore-gpu-blocklist --enable-gpu-rasterization --enable-zero-copy
or
$ vivaldi --ignore-gpu-blocklist --enable-gpu-rasterization --enable-zero-copy --use-gl={egl or wayland or desktop}
```
Additional-2 steps to reproduce the behavaior:
1. Override this.
``` 
  (final: prev: {
    vivaldi = prev.vivaldi.overrideAttrs (old: {
     # Add dependence
      buildInputs = old.buildInputs ++ [
        prev.wayland
      ];
      nativeBuildInputs = old.nativeBuildInputs ++ [
        prev.wayland
      ];
      installPhase = ''
          runHook preInstall
          mkdir -p "$out"
          cp -r opt "$out"
          mkdir "$out/bin"
          ln -s "$out/opt/vivaldi/vivaldi" "$out/bin/vivaldi"
          mkdir -p "$out/share"
          cp -r usr/share/{applications,xfce4} "$out"/share
          substituteInPlace "$out"/share/applications/*.desktop \
            --replace /usr/bin/vivaldi "$out"/bin/vivaldi
          substituteInPlace "$out"/share/applications/*.desktop \
            --replace vivaldi-stable vivaldi
          local d
          # Link libwayland-client.so and libwayland-client.so.0 to vivaldi
          ln -s "${prev.wayland}/lib/libwayland-client.so" $out/opt/vivaldi/lib/libwayland-client.so
          ln -s "${prev.wayland}/lib/libwayland-client.so.0" $out/opt/vivaldi/lib/libwayland-client.so.0
          ln -s "${prev.wayland}/lib/libwayland-client.so" $out/opt/vivaldi/libwayland-client.so
          ln -s "${prev.wayland}/lib/libwayland-client.so.0" $out/opt/vivaldi/libwayland-client.so.0
          for d in 16 22 24 32 48 64 128 256; do
            mkdir -p "$out"/share/icons/hicolor/''${d}x''${d}/apps
            ln -s \
              "$out"/opt/vivaldi/product_logo_''${d}.png \
              "$out"/share/icons/hicolor/''${d}x''${d}/apps/vivaldi.png
          done
          wrapProgram "$out/bin/vivaldi" \
            --add-flags ${prev.lib.escapeShellArg ""} \
            --suffix XDG_DATA_DIRS : ${prev.gtk3}/share/gsettings-schemas/${prev.gtk3.name}/ \
            --suffix LD_LIBRARY_PATH : ${old.libPath}
        '' + ''
          runHook postInstall
        '';
   });
```
2. Build vivaldi & Launch vivaldi

### Expected behavior
Enable "Hardware acceleration" and WebGL

### Screenshots
- `--use-gl=egl`
![image](https://user-images.githubusercontent.com/24451978/205306120-5e07c2dd-ecc8-43c5-a800-fd5473fcb730.png)

- `--use-gl=wayland`
![image](https://user-images.githubusercontent.com/24451978/205305941-329472d6-53d2-4688-8d5f-c13c904a1fe9.png)

- `--use-gl=desktop`
![image](https://user-images.githubusercontent.com/24451978/205306275-d2ae790e-1d44-434f-8613-9a10d7b36c85.png)

- Check `vivaldi:gpu`
![image](https://user-images.githubusercontent.com/24451978/205305814-cc3d43cb-d3a3-4e38-b2bb-dd3c85a4ff6c.png)

### Additional context
Chromium and brave enable "Hardware acceleration" and WebGL. (2022/12/02)
Running environment is Xorg.

### Notify maintainers

@otwieracz @badmutex

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.9, NixOS, 23.05 (Stoat), 23.05.20221127.a115bb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(sumi): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204109
