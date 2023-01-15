From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin.apple_sdk_11_0.stdenv: Libsystem is taken from the old SDK stdenv
Date: Sun, 15 Jan 2023 14:41:39 +0000
Message-ID: <210923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210923
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Trying to use `darwin.apple_sdk_11_0.callPackage` will still put the older Apple SDK's Libsystem in the closure. Adding `Libsystem` to buildInputs (and inheriting from 11 it at `callPackage`) changes behaviour and Libsystem is now take from SDK 11.

### Expected behavior
A clear and concise description of what you expected to happen.
```Nix
  toybox = darwin.apple_sdk_11_0.callPackage ../tools/misc/toybox { };
```
and
```Nix
  toybox = darwin.apple_sdk_11_0.callPackage ../tools/misc/toybox {
    inherit (darwin.apple_sdk_11_0) Libsystem;
  };
```
should be identical but actually aren't.

### Additional context
Add any other context about the problem here.

Discovered while trying to unbreak toybox: https://github.com/NixOS/nixpkgs/pull/210894

### Notify maintainers

@NixOS/darwin-maintainers @reckenrode

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210923
