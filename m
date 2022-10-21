From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImHex finds multiple builtin plugins
Date: Fri, 21 Oct 2022 19:49:21 +0000
Message-ID: <197109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197109
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching `imhex`, the main window is greyed out and can't be interacted with. A second window opens with the following text:

> ImHex found and attempted to load multiple built-in plugins!
> Make sure you installed ImHex correctly and, if needed,
> cleaned up older installations correctly,
> There should be exactly one 'builtin.hexplug' file in any one your plugin folders.

A list of paths follows. Only the following two have a checkmark in the "Exists" column, all others have a cross:
- `/run/current-system/sw/share/imhex/plugins/builtin.hexplug`
- `/nix/store/kqwpmv4mlxqvd785g46gnr8zr9c9rb13-imhex-1.19.3/bin/plugins/builtin.hexplug`

On stdout, `imhex` prints `[21:31:21] [ERROR] [main] Found more than one built-in plugin!`

### Steps To Reproduce
0. Use gnome?
1. Install and launch ImHex

### Expected behavior
ImHex launches normally and can be interacted with.

### Screenshots
![image](https://user-images.githubusercontent.com/11077553/197277646-f86b20b6-b89e-49fa-8ced-9c944b6a12a3.png)

### Additional context
A few days ago in #184488, it seemed to work for people. The `imhex/default.nix` file wasn't changed since then.

### Notify maintainers
@Luis-Hebendanz @peterhoeg

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11pre419179.b7d8c687782`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager, nixos"`
 - channels(joscha): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197109
