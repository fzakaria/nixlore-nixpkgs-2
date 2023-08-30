From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qtile
Date: Wed, 30 Aug 2023 10:34:15 +0000
Message-ID: <252320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252320
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *qtile*

### Build log

https://gist.github.com/misumisumi/593302920c2f33a21cb65d69f9875bfe

### Additional context

The issue is related to that raised in qtile/qtile#4346.
Here is what I used to make the build pass using override.
I would be happy if you could use it as a reference.
```nix
  (final: prev: {
    python3 = prev.python3.override {
      packageOverrides = pfinal: pprev: {
        qtile = pprev.qtile.overrideAttrs (old:
          let
            _xcffib =
              let
                pname = "xcffib";
                version = "1.5.0";
              in
              pprev.${pname}.overrideAttrs (old: {
                inherit pname version;
                patches = [ ];
                src = prev.fetchPypi {
                  inherit pname version;
                  hash = "sha256-qVyUZfL5e0/O3mBr0eCEB6Mt9xy3YP1Xv+U2d9tpGsw=";
                };
              });
            _pywlroots =
              let
                pname = "pywlroots";
                version = "0.16.4";
              in
              pprev.${pname}.overrideAttrs (old: {
                inherit pname version;
                buildInputs = with prev; [ libinput libxkbcommon pixman xorg.libxcb udev wayland wlroots_0_16 ];
                src = prev.fetchPypi {
                  inherit pname version;
                  hash = "sha256-+1PILk14XoA/dINfoOQeeMSGBrfYX3pLA6eNdwtJkZE=";
                };
              });
          in
          {
            src = prev.fetchFromGitHub {
              owner = "qtile";
              repo = "qtile";
              rev = "5711b5e7759c46a3c8a3fbf5e47ed767e91f3821";
              hash = "sha256-H7ffTytfQVAFY5AfyC+wLwGFtuvCMGQZ2O5eG4hvpA4=";
            };
            postPatch = old.postPatch + ''
              substituteInPlace libqtile/backend/wayland/cffi/cairo_buffer.py \
                --replace drm_fourcc.h libdrm/drm_fourcc.h
            '';
            buildInputs = with prev; [
              libinput
              wayland
              wlroots_0_16
              libxkbcommon
              libdrm
            ];
            propagatedBuildInputs = with prev; with pprev; [
              _xcffib
              (cairocffi.override { withXcffib = true; xcffib = _xcffib; })
              python-dateutil
              dbus-python
              dbus-next
              mpd2
              psutil
              pyxdg
              pygobject3
              pywayland
              _pywlroots
              xkbcommon
              pulseaudio
            ];
          });
      };
    };
  })

```
### Notify maintainers

@kamilchm
@arjan-s

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.12, NixOS, 23.11 (Tapir), 23.11.20230825.5690c42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(sumi): `""`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/sumi/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252320
