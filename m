From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Thu, 16 Mar 2023 02:20:29 +0000
Message-ID: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building a Windows executable in a Nix derivation, the strip operation during the fixup phase sets that executable's timestamp to the build time, preventing those executables from being reproducible.

Note that this only happens when the host and target architectures match; this cannot be reproduced with a darwin/arm64 host, f/e, but does reproduce on linux/amd64.

### Steps To Reproduce
Evaluate the following derivation on an amd64 host:
```nix
{ pkgs ? import <nixpkgs> {}, stdenv ? pkgs.stdenv }:
stdenv.mkDerivation rec {
  name = "hello-windows";
  dontUnpack = true;
  dontInstall = true;
  src = pkgs.writeText "hello.go" ''
    package main
    import "fmt"
    func main() { fmt.Println("hello") }
  '';
  pythonWithPefile = pkgs.python3.withPackages (p: [p.pefile]);
  checkTimestamp = ''
    peStamp=$(cd "$out" || exit
      { ${pythonWithPefile}/bin/python -c 'import pefile; print(pefile.PE("hello.exe").dump_info())' 2>/dev/null ||:; } | grep -m 1 -e TimeDateStamp
    )
    if [[ $peStamp = *"1970 UTC"* ]]; then
      echo "GOOD: PE header timestamp is zero" >&2
    else
      echo "BAD: PE header timestamp is nonzero" >&2
      exit 1
    fi
  '';
  buildPhase = ''
    mkdir -p "$out" || exit
    HOME=$PWD CGO_ENABLED=0 GOOS=windows GOARCH=amd64 ${pkgs.go}/bin/go build -o "$out/hello.exe" "$src" || exit
    ${checkTimestamp}
  '';
  postFixup = ''
    ${checkTimestamp}
  '';
}
```
If the above is built on darwin/arm64, it correctly emits `GOOD: PE header timestamp is zero` twice; once after the build phase, and once in the post-fixup phase.

If the above is built on linux/amd64, it emits `GOOD: PE header timestamp is zero` once in the build phase; but then emits `BAD: PE header timestamp is nonzero` in the fixup phase.

This appears to be a regression: It did not happen with 22.05, but does happen on 22.11 and current unstable.

Setting `dontStrip = true` prevents this behavior.

### Expected behavior
PE executable timestamps should not be modified during the build process; or, if they are modified, they should be zeroed to improve reproducibility (same rationale as setting filesystem metadata timestamps to zero in the Nix store) when previously nonzero.

### Screenshots
```none
building '/nix/store/nwv8r5hdf9c5x40z2klsxzgdyx7sc3dw-hello-windows.drv'...
patching sources
configuring
no configure script, doing nothing
building
declare -- peStamp="0x88       0x4   TimeDateStamp:                 0x0        [Thu Jan  1 00:00:00 1970 UTC]"
GOOD: PE header timestamp is zero
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4mj9b0b9k59qky7fka5yc1gifz4vz2zc-hello-windows
checking for references to /build/ in /nix/store/4mj9b0b9k59qky7fka5yc1gifz4vz2zc-hello-windows...
patching script interpreter paths in /nix/store/4mj9b0b9k59qky7fka5yc1gifz4vz2zc-hello-windows
stripping (with command strip and flags -S) in  /nix/store/4mj9b0b9k59qky7fka5yc1gifz4vz2zc-hello-windows/bin
declare -- peStamp="0x88       0x4   TimeDateStamp:                 0x64127B83 [Thu Mar 16 02:14:27 2023 UTC]"
BAD: PE header timestamp is nonzero
```
### Notify maintainers

@trofi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221419
