From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk-layer-shell is missing vapi file in dev
Date: Sat, 15 Oct 2022 18:31:55 +0000
Message-ID: <196173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196173
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gtk-layer-shell is missing the VAPI file, I found this with a Flake I've been working on.
After I ran a GC on the store, the VAPI file disappeared.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p gtk-layer-shell`
2. `find $(pkg-config --cflags gtk-layer-shell-0 | sed -e 's/-I//g' -e 's|include/gtk-layer-shell||g')`

### Expected behavior
`find $(pkg-config --cflags gtk-layer-shell-0 | sed -e 's/-I//g' -e 's|include/gtk-layer-shell||g')` should print a line with `share/vala/vapi/gtk-layer-shell-0.vapi`.

### Additional context
gtk-layer-shell generates the VAPI file in meson, at [`src/meson.build:43-49`](https://github.com/wmww/gtk-layer-shell/blob/3ac6dbcbd8d53d5f1dadd055680555d08c56368a/src/meson.build#L43-L49).

### Notify maintainers
@eonpatapon

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.71, NixOS, 22.05 (Quokka), 22.05.3441.fe76645aaf2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"expidus, nixos-22.05"`
 - channels(ross): `"expidus"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196173
