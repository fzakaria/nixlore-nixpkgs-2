From: "prtzl" <prtzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stm32cubemx desktop file not found in cinnamon launcher
Date: Thu, 27 Oct 2022 21:57:52 +0000
Message-ID: <198152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198152
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have stm32cubemx installed using home-manager on nixos. There is no desktop icon available to launch the app despite `desktopItems` beeing declared in the derivation: https://github.com/NixOS/nixpkgs/issues/198150#issue-1426305366. I am not familiar with `makeDesktopItem` so I created a workaround that works for me.
I'm using cinnamon DE.

### Steps To Reproduce
1. Install stm32cubemx package from (unstable).
2. Restart DE.
3. No icon available in launcher.

### Expected behavior
STM32CubeMX launcher with icon should be available.

### Additional context
I added a desktop file to the derivation in the `buildCommand` in `$out/share/applications/stm32cubemx.desktop` and sure enaugh it worked: https://github.com/prtzl/nixpkgs/blob/db2c2b9e9834ac4e45652d843b8afe380055af9e/pkgs/development/embedded/stm32/stm32cubemx/default.nix#L58-L69

### Notify maintainers
@r-ryantm 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/nc0g25p24z5jj4jm509wfczg6r2xxk9m-nix-info
copying path '/nix/store/nc0g25p24z5jj4jm509wfczg6r2xxk9m-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.2, NixOS, 22.05 (Quokka), 22.05.20221024.6107f97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(matej): `"nixpkgs"`
 - nixpkgs: `/home/matej/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198152
