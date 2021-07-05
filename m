From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mark wshowkeys as broken or drop
Date: Mon, 05 Jul 2021 19:32:26 +0000
Message-ID: <129362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129362
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

[wshowkeys](https://git.sr.ht/~sircmpwn/wshowkeys) has been broken for a few Sway/wlroots releases I believe.

I didn't find any active fork of the project to replace it so I'm in favor of dropping the package.
I don't know the procedure to drop a package though.

**To Reproduce**

``` nix
{
  environment.systemPackages = [ pkgs.wshowkeys ];
  security.wrappers.wshowkeys.source = "${pkgs.wshowkeys}/bin/wshowkeys";
}
```

``` console
$ WAYLAND_DEBUG=1 wshowkeys -a top
[1164038.895]  -> wl_display@1.get_registry(new id wl_registry@2)
[1164038.910]  -> wl_display@1.sync(new id wl_callback@3)
[1164038.966] wl_display@1.delete_id(3)
[1164038.971] wl_registry@2.global(1, "wl_shm", 1)
[1164038.977]  -> wl_registry@2.bind(1, "wl_shm", 1, new id [unknown]@4)
[1164038.983] wl_registry@2.global(2, "wl_drm", 2)
[1164038.990] wl_registry@2.global(3, "zwp_linux_dmabuf_v1", 3)
[1164038.997] wl_registry@2.global(4, "wl_compositor", 4)
[1164039.004]  -> wl_registry@2.bind(4, "wl_compositor", 4, new id [unknown]@5)
[1164039.009] wl_registry@2.global(5, "wl_subcompositor", 1)
[1164039.014] wl_registry@2.global(6, "wl_data_device_manager", 3)
[1164039.018] wl_registry@2.global(7, "zwlr_gamma_control_manager_v1", 1)
[1164039.025] wl_registry@2.global(8, "zxdg_output_manager_v1", 3)
[1164039.031]  -> wl_registry@2.bind(8, "zxdg_output_manager_v1", 1, new id [unknown]@6)
[1164039.039] wl_registry@2.global(9, "org_kde_kwin_idle", 1)
[1164039.045] wl_registry@2.global(10, "zwp_idle_inhibit_manager_v1", 1)
[1164039.053] wl_registry@2.global(11, "zwlr_layer_shell_v1", 4)
[1164039.062]  -> wl_registry@2.bind(11, "zwlr_layer_shell_v1", 1, new id [unknown]@7)
[1164039.071] wl_registry@2.global(12, "xdg_wm_base", 2)
[1164039.078] wl_registry@2.global(13, "zwp_tablet_manager_v2", 1)
[1164039.085] wl_registry@2.global(14, "org_kde_kwin_server_decoration_manager", 1)
[1164039.095] wl_registry@2.global(15, "zxdg_decoration_manager_v1", 1)
[1164039.101] wl_registry@2.global(16, "zwp_relative_pointer_manager_v1", 1)
[1164039.108] wl_registry@2.global(17, "zwp_pointer_constraints_v1", 1)
[1164039.115] wl_registry@2.global(18, "wp_presentation", 1)
[1164039.120] wl_registry@2.global(19, "zwlr_output_manager_v1", 2)
[1164039.128] wl_registry@2.global(20, "zwlr_output_power_manager_v1", 1)
[1164039.132] wl_registry@2.global(21, "zwp_input_method_manager_v2", 1)
[1164039.140] wl_registry@2.global(22, "zwp_text_input_manager_v3", 1)
[1164039.146] wl_registry@2.global(23, "zwlr_foreign_toplevel_manager_v1", 3)
[1164039.151] wl_registry@2.global(24, "zwlr_export_dmabuf_manager_v1", 1)
[1164039.156] wl_registry@2.global(25, "zwlr_screencopy_manager_v1", 3)
[1164039.165] wl_registry@2.global(26, "zwlr_data_control_manager_v1", 2)
[1164039.170] wl_registry@2.global(27, "zwp_primary_selection_device_manager_v1", 1)
[1164039.177] wl_registry@2.global(28, "wp_viewporter", 1)
[1164039.185] wl_registry@2.global(29, "zxdg_exporter_v1", 1)
[1164039.190] wl_registry@2.global(30, "zxdg_importer_v1", 1)
[1164039.197] wl_registry@2.global(31, "zxdg_exporter_v2", 1)
[1164039.203] wl_registry@2.global(32, "zxdg_importer_v2", 1)
[1164039.209] wl_registry@2.global(33, "xdg_activation_v1", 1)
[1164039.217] wl_registry@2.global(34, "zwp_virtual_keyboard_manager_v1", 1)
[1164039.223] wl_registry@2.global(35, "zwlr_virtual_pointer_manager_v1", 2)
[1164039.229] wl_registry@2.global(36, "zwlr_input_inhibit_manager_v1", 1)
[1164039.236] wl_registry@2.global(37, "zwp_keyboard_shortcuts_inhibit_manager_v1", 1)
[1164039.245] wl_registry@2.global(38, "wl_seat", 7)
[1164039.251]  -> wl_registry@2.bind(38, "wl_seat", 5, new id [unknown]@8)
[1164039.263] wl_registry@2.global(39, "zwp_pointer_gestures_v1", 1)
[1164039.268] wl_registry@2.global(43, "wl_output", 3)
[1164039.278]  -> wl_registry@2.bind(43, "wl_output", 3, new id [unknown]@9)
[1164039.287] wl_callback@3.done(47193)
[1164039.290]  -> wl_display@1.sync(new id wl_callback@3)
[1164039.329] wl_display@1.delete_id(3)
[1164039.332] wl_seat@8.name("seat0")
[1164182.928] wl_seat@8.capabilities(3)
[1164182.939]  -> wl_seat@8.get_keyboard(new id wl_keyboard@10)
[1164182.945] wl_output@9.geometry(0, 0, 1190, 340, 0, "Samsung Electric Company", "LC49G95T", 0)
[1164182.958] wl_output@9.mode(1, 5120, 1440, 239761)
[1164182.970] wl_output@9.scale(1)
[1164182.974] wl_output@9.done()
[1164182.976] wl_callback@3.done(47193)
[1164182.979]  -> wl_compositor@5.create_surface(new id wl_surface@3)
[1164182.983]  -> zwlr_layer_shell_v1@7.get_layer_surface(new id zwlr_layer_surface_v1@11, wl_surface@3, nil, 2, "showkeys")
[1164182.995]  -> zwlr_layer_surface_v1@11.set_anchor(1)
[1164182.998]  -> zwlr_layer_surface_v1@11.set_margin(32, 32, 32, 32)
[1164183.004]  -> zwlr_layer_surface_v1@11.set_exclusive_zone(-1)
[1164183.007]  -> wl_surface@3.commit()
[1164183.233]  -> wl_surface@3.attach(nil, 0, 0)
[1164183.246]  -> wl_surface@3.commit()
[1164183.254] wl_display@1.error(zwlr_layer_surface_v1@11, 1, "width 0 requested without setting left and right anchors")
zwlr_layer_surface_v1@11: error 1: width 0 requested without setting left and right anchors
wl_display_dispatch: Protocol error
```

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@primeos

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.9-zen1, NixOS, 21.11.20210626.2274a92 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `""`
 - channels(nicolas): `""`
 - nixpkgs: `/nix/store/v0rgy190p0afr4j2m2ifzpk6nlcmcmj6-5ix7h6cydwnbz46f94dvqhfiiggp8xwd-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: wshowkeys
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129362
