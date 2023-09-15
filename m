From: "cloudlena" <cloudlena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Altair GraphQL Client doesn't support `NIXOS_OZONE_WL`
Date: Fri, 15 Sep 2023 09:53:08 +0000
Message-ID: <255263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255263
X-GitHub-Login: cloudlena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Altair GraphQL Client doesn't respect the common `NIXOS_OZONE_WL` environment variable to start its Electron app in Wayland mode.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set the `NIXOS_OZONE_WL` environment variable to `"1"`
2. Install `altair` package (https://github.com/NixOS/nixpkgs/blob/f6401f26d06675f1c6ccfd0b5d2f676643dac68e/pkgs/development/tools/altair-graphql-client/default.nix)
3. On Wayland, it's only displayed through XWayland

### Expected behavior

I would expect the package to respect the `NIXOS_OZONE_WL` flag (like `signal-desktop` does https://github.com/NixOS/nixpkgs/blob/f6401f26d06675f1c6ccfd0b5d2f676643dac68e/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix#L155
and set the `--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations` flags accordingly for the Altair GraphQL Client.

### Additional context

I'm using Hyprland on `nixos-unstable`.

### Notify maintainers

@evalexpr 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11.20230914.f2ea252`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255263
