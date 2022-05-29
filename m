From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pico-sdk is missing tinyusb submodule
Date: Sun, 29 May 2022 13:53:42 +0000
Message-ID: <175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175297
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pico-sdk` as provided by nixpkgs is missing the `tinyusb` submodule needed for usb functionality and serial console via `pico_enable_stdio_usb()`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create nix-shell with pico-sdk available in shell via shellHook `export PICO_SDK_PATH="${pkgs.pico-sdk}/lib/pico-sdk"`
2. Create a pi pico project with cmake using the PICO_SDK_PATH in the nix store
3. Cmake will issue the following warning:

`[cmake]   TinyUSB submodule has not been initialized; USB support will be unavailable`
`[cmake]   hint: try 'git submodule update --init' from your SDK directory`

### Expected behavior

TinyUSB submodule should be available to cmake via pico-sdk.

### Notify maintainers
@muscaln
@musfay

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175297
