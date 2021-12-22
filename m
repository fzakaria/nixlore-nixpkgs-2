From: "karnawhat" <karnawhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XQuartz does not display anything on screen
Date: Wed, 22 Dec 2021 19:35:18 +0000
Message-ID: <151816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151816
X-GitHub-Login: karnawhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When attempting to run any GUI application that depends on X11/XQuartz, the X11 server seem to startup, but no graphics are displayed locally. Running just the XQuartz binary (via the commandline `XQuartz`), results in the XQuartz app opening, but then immediately crashing with an error message "Failed to activate core devices."

### Steps To Reproduce

1. Create and activate a `nix-shell` environment with a (relatively new) version of nixpkgs:
```nix
# shell.nix
{ nixpkgs ? import (
  fetchTarball {
    name = "nixpkgs-21.08";
    url = "https://github.com/nixos/nixpkgs/archive/" +
      "fbafeb7ad5dd6196fcc5d84264e1706653a62f81.tar.gz";
    sha256 = "1kvx8j1z0xwfqjh33l3plhjc6dkjdg5md6zg667abdi06sg9w8pk";
  }) {}
}:

with nixpkgs;

mkShell {
  buildInputs = [
    llvmPackages_12.clang
    xorg.xeyes
    xquartz # for darwin only
  ];
  # Automate process of extracting correct paths to binaries. This (somewhat)
  # hacky approach works despite the fact that there might be multiple different
  # versions of the pkg of interest, as each version has its own unique hash.
  shellHook = ''
    clang_dir=$(ls -l /nix/store/ | grep ${llvmPackages_12.clang.pname + "-" +
      llvmPackages_12.clang.version} | grep '^d' | awk '/ / {print $NF}')
    export PATH="/nix/store/$clang_dir/bin:$PATH"
  '';
}
```
2. Run `xquartz-install` to install xquartz as per the [instructions](https://github.com/NixOS/nixpkgs/blob/dd2d0191a046bc79f36d3682e8532e0e729608d1/pkgs/servers/x11/xquartz/default.nix)

3. Ensure that the DISPLAY environment variable is now set (note: you may need to logout for it to be set).
```console
$ echo $DISPLAY
/private/tmp/com.apple.launchd.pahMNJkiNX/org.nixos.xquartz:0
```
4. Run `xeyes` from the command line. The process hangs here, and no graphics are displayed.

### Expected behavior

The application runs without error and displays the requested objects in a new Window on screen.

### Screenshots

N.A., but can attach if it helps.

### Additional context

NOTE: This pertains to and tested on darwin-based systems. Attempting to install/use XQuartz with `nix-env` results in the same problems. However, when using XQuartz downloaded via the disk installer `.dmg`, all applications work well, e.g. the graphics are displayed properly.

### Notify maintainers

@cstrahan

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels: `"darwin-20.09pre246307.9b8530e3721, nixpkgs-21.03pre250093.0da76dab4c2"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151816
