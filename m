From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wine fails to launch anything
Date: Sat, 03 Sep 2022 09:21:13 +0000
Message-ID: <189567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189567
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Wine fails to launch any program, including `winecfg`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Remove or rename `~/.wine/`
2. Run `winecfg`

This outputs the following.
```console
wine: created the configuration directory '/home/aidan/.wine'
002c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
0048:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
0040:err:seh:NtRaiseException Unhandled exception code c0000005 flags 0 addr 0x7bc2e42f
0048:err:seh:NtRaiseException Unhandled exception code c0000005 flags 0 addr 0xff1979ee
002c:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
002c:err:winediag:nodrv_CreateWindow The explorer process failed to start.
0050:err:seh:NtRaiseException Unhandled exception code c0000005 flags 0 addr 0x7bc2e42f
wine: configuration in L"/home/aidan/.wine" has been updated.
wine: Unhandled page fault on execute access to 7DC87290 at address 7DC87290 (thread 002c), starting debugger...
002c:err:seh:start_debugger Couldn't start debugger L"winedbg --auto 40 52" (2)
Read the Wine Developers Guide on how to set up winedbg or another debugger
wine: could not load kernel32.dll, status c0000135
```

Subsequent runs output a bit less.
```console
002c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
wine: Unhandled page fault on execute access to 7E5DCE80 at address 7E5DCE80 (thread 002c), starting debugger...
002c:err:seh:start_debugger Couldn't start debugger L"winedbg --auto 40 52" (2)
Read the Wine Developers Guide on how to set up winedbg or another debugger
wine: could not load kernel32.dll, status c0000135
```

### Expected behavior
The `winecfg` window appears.

### Notify maintainers
@avnik @7c6f434c @bendlas @jmc-figueira

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.05 (Quokka), 22.05.20220831.067d5d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189567
