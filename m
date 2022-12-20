From: "mitchjust-canva" <mitchjust-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jxrlib fails to run on MacOS
Date: Tue, 20 Dec 2022 00:59:03 +0000
Message-ID: <206953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206953
X-GitHub-Login: mitchjust-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `jxrlib` package fails to run on MacOS. Running either `JxrDecApp` or `JxrEncApp` fails due to the `libjpegxr.dylib` and `libjxrglue.dylib` libraries not being linked correctly:

```
% JxrDecApp
dyld[99422]: Library not loaded: '/private/tmp/nix-build-jxrlib-1.1.drv-0/source/build/libjxrglue.dylib'
  Referenced from: '/nix/store/wxh18ibqx979pcb8bh8cj52hxx3a2z13-jxrlib-1.1/bin/JxrDecApp'
  Reason: tried: '/private/tmp/nix-build-jxrlib-1.1.drv-0/source/build/libjxrglue.dylib' (no such file), '/usr/local/lib/libjxrglue.dylib' (no such file), '/usr/lib/libjxrglue.dylib' (no such file)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix-env -iA nixpkgs.jxrlib`
2. `$ JxrEncApp`

### Expected behavior
The binary does not fail to launch

### Additional context
The libraries are present at
```
/nix/store/377aj855cyinhyn33qg83jx6xzwa32s9-jxrlib-1.1/lib/libjxrglue.dylib
/nix/store/377aj855cyinhyn33qg83jx6xzwa32s9-jxrlib-1.1/lib/libjpegxr.dylib
```

### Notify maintainers
@romildo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(mitchjust): `"canvapkgs, nixpkgs-22.05pre379834.41cc1d5d958"`
 - nixpkgs: `/Users/mitchjust/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206953
