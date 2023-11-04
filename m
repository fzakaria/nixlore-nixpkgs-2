From: "Prn-Ice" <Prn-Ice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Flutter renderer: No available configurations for the given pixel format
Date: Sat, 04 Nov 2023 08:31:53 +0000
Message-ID: <248097.c1793382950@nixpkgs.nixlore.dev>
In-Reply-To: <248097@nixpkgs.nixlore.dev>
References: <248097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248097#issuecomment-1793382950
X-GitHub-Login: Prn-Ice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a slightly different error with your config.
```sh
flutter run --device-id linux --hot --debug
Launching lib/main.dart on Linux in debug mode...
Building Linux application...                                           
Gtk-Message: 09:24:42.794: Failed to load module "colorreload-gtk-module"
Gtk-Message: 09:24:42.794: Failed to load module "window-decorations-gtk-module"

** (reproducible_app:78829): WARNING **: 09:24:42.841: Failed to start Flutter renderer: No GL implementation is available
```

```sh
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 23.11 (Tapir), 23.11.20231102.fa804ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
