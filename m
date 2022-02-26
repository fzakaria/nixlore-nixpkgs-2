From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wev fails to run on Gnome
Date: Sat, 26 Feb 2022 22:56:59 +0000
Message-ID: <162026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162026
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`wev` is essentially unusable in NixOS 21.11 with Gnome 41: no keypresses are logged, no corresponding window is created.

### Steps To Reproduce

1. Install wev via nix-env or globally;
2. Run it with `$ wev`.

### Observed behavior

No window is shown, the following error is in the terminal:

    wl_registry@2: error 0: invalid version for global wl_seat (18): have 5, wanted 6

### Expected behavior
A wev's window should appear, a log of keypresses should be in the terminal.

### Additional info

```console
% wev -g
[02:     wl_registry] global: interface: 'wl_compositor', version: 4, name: 1
[02:     wl_registry] global: interface: 'wl_drm', version: 2, name: 2
[02:     wl_registry] global: interface: 'wl_shm', version: 1, name: 3
[02:     wl_registry] global: interface: 'wl_output', version: 2, name: 4
[02:     wl_registry] global: interface: 'wl_output', version: 2, name: 5
[02:     wl_registry] global: interface: 'zxdg_output_manager_v1', version: 3, name: 6
[02:     wl_registry] global: interface: 'wl_data_device_manager', version: 3, name: 7
[02:     wl_registry] global: interface: 'zwp_primary_selection_device_manager_v1', version: 1, name: 8
[02:     wl_registry] global: interface: 'gtk_primary_selection_device_manager', version: 1, name: 9
[02:     wl_registry] global: interface: 'wl_subcompositor', version: 1, name: 10
[02:     wl_registry] global: interface: 'xdg_wm_base', version: 3, name: 11
[02:     wl_registry] global: interface: 'zxdg_shell_v6', version: 1, name: 12
[02:     wl_registry] global: interface: 'wl_shell', version: 1, name: 13
[02:     wl_registry] global: interface: 'gtk_shell1', version: 5, name: 14
[02:     wl_registry] global: interface: 'wp_viewporter', version: 1, name: 15
[02:     wl_registry] global: interface: 'zwp_pointer_gestures_v1', version: 1, name: 16
[02:     wl_registry] global: interface: 'zwp_tablet_manager_v2', version: 1, name: 17
[02:     wl_registry] global: interface: 'wl_seat', version: 5, name: 18
[02:     wl_registry] global: interface: 'zwp_relative_pointer_manager_v1', version: 1, name: 19
[02:     wl_registry] global: interface: 'zwp_pointer_constraints_v1', version: 1, name: 20
[02:     wl_registry] global: interface: 'zxdg_exporter_v1', version: 1, name: 21
[02:     wl_registry] global: interface: 'zxdg_importer_v1', version: 1, name: 22
[02:     wl_registry] global: interface: 'zwp_linux_dmabuf_v1', version: 3, name: 23
[02:     wl_registry] global: interface: 'zwp_keyboard_shortcuts_inhibit_manager_v1', version: 1, name: 24
[02:     wl_registry] global: interface: 'zwp_text_input_manager_v3', version: 1, name: 25
[02:     wl_registry] global: interface: 'gtk_text_input_manager', version: 1, name: 26
[02:     wl_registry] global: interface: 'wp_presentation', version: 1, name: 27
[02:     wl_registry] global: interface: 'xdg_activation_v1', version: 1, name: 28
wl_registry@2: error 0: invalid version for global wl_seat (18): have 5, wanted 6
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.10, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336147.4275a321bea"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Maintainer pings

@primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162026
