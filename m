From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: unstable-2020-11-22 -> 20210314 (+ fix build)
Date: Thu, 01 Apr 2021 11:59:50 +0000
Message-ID: <118208.rc605597543@nixpkgs.nixlore.dev>
In-Reply-To: <118208.rc605449375@nixpkgs.nixlore.dev>
References: <118208@nixpkgs.nixlore.dev> <118208.rc605449375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118208#discussion_r605597543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -77,21 +79,17 @@ rustPlatform.buildRustPackage {
> [...]
> -  cp $releaseDir/wezterm-gui "$OUT_APP"
> -  cp $releaseDir/strip-ansi-escapes "$OUT_APP"
> +    mkdir -p "$out/Applications"
> +    OUT_APP="$out/Applications/WezTerm.app"
> +    cp -r assets/macos/WezTerm.app "$OUT_APP"
> +    rm $OUT_APP/*.dylib
> +    cp -r assets/shell-integration/* "$OUT_APP"
> +    ln -s $out/bin/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$OUT_APP"

```
results/wezterm/bin/wezterm
 2021-04-01T11:59:05.989Z INFO  wezterm_mux_server_impl::local > setting up /run/user/1000/wezterm/gui-sock-374667
 2021-04-01T11:59:05.990Z ERROR wezterm_gui                    > failed to open X11 display; terminating
 2021-04-01T11:59:05.991Z ERROR wezterm_toast_notification::dbus > while showing notification: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Notifications was not provided by any .service files
 ```

I am to lazy to test this not headless but it looks already not quite right.
