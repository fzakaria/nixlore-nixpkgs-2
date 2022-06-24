From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: failure to create tray icon
Date: Fri, 24 Jun 2022 19:59:41 +0000
Message-ID: <178892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178892
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Signal fails to create its tray icon due to a missing runtime dependency.

### Steps To Reproduce

With a system tray (e.g. `gnomeExtensions.appindicator`) available, start Signal with [`--use-tray-icon`](https://github.com/signalapp/Signal-Desktop/issues/2210). Signal logs an error and no tray icon appears:

> ```console
> $ nix-shell --packages 'pkgs.signal-desktop' --run 'signal-desktop --use-tray-icon'
> …
> {"level":30,"time":"2022-06-24T19:26:59.675Z","pid":143240,"hostname":"laptop","msg":"System tray service: created"}
> {"level":30,"time":"2022-06-24T19:26:59.676Z","pid":143240,"hostname":"laptop","msg":"System tray service: updating main window. Previously, there was not a window, and now there is"}
> {"level":30,"time":"2022-06-24T19:26:59.676Z","pid":143240,"hostname":"laptop","msg":"System tray service: rendering no tray"}
> {"level":30,"time":"2022-06-24T19:26:59.676Z","pid":143240,"hostname":"laptop","msg":"System tray service: enabling"}
> {"level":30,"time":"2022-06-24T19:26:59.676Z","pid":143240,"hostname":"laptop","msg":"System tray service: rendering the tray"}
> {"level":30,"time":"2022-06-24T19:26:59.676Z","pid":143240,"hostname":"laptop","msg":"System tray service: creating the tray"}
> [143240:0624/122659.678303:ERROR:browser_main_loop.cc(269)] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
> [143240:0624/122659.679224:ERROR:browser_main_loop.cc(269)] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
> ```
>
> https://user-images.githubusercontent.com/1844746/175656299-37ad9e66-b3ef-4ddb-b8c3-d9955cfc86a8.png

### Expected behavior

Adding `libappindicator-gtk3` as a runtime dependency restores the expected behavior—the error message is gone and the tray icon appears:

> ```console
> $ nix-shell --packages 'pkgs.signal-desktop.overrideAttrs (a: { runtimeDependencies = a.runtimeDependencies ++ [ pkgs.libappindicator-gtk3 ]; } )' --run 'signal-desktop --use-tray-icon'
> …
> {"level":30,"time":"2022-06-24T19:33:24.345Z","pid":145914,"hostname":"laptop","msg":"System tray service: created"}
> {"level":30,"time":"2022-06-24T19:33:24.345Z","pid":145914,"hostname":"laptop","msg":"System tray service: updating main window. Previously, there was not a window, and now there is"}
> {"level":30,"time":"2022-06-24T19:33:24.346Z","pid":145914,"hostname":"laptop","msg":"System tray service: rendering no tray"}
> {"level":30,"time":"2022-06-24T19:33:24.346Z","pid":145914,"hostname":"laptop","msg":"System tray service: enabling"}
> {"level":30,"time":"2022-06-24T19:33:24.346Z","pid":145914,"hostname":"laptop","msg":"System tray service: rendering the tray"}
> {"level":30,"time":"2022-06-24T19:33:24.346Z","pid":145914,"hostname":"laptop","msg":"System tray service: creating the tray"}
> ```
>
> https://user-images.githubusercontent.com/1844746/175656486-94e5e173-08f3-4a48-bbfa-18d7b742c9a2.png

### Additional context

I think this problem started upon updating to NixOS 22.05, but I wasn’t paying close attention to it.

### Notify maintainers

@mic92 @equirosa

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.1191.ccf8bdf7262`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-hardware"`
 - channels(user): `"home-manager-22.05.tar.gz, nixos-unstable, rust-overlay"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178892
