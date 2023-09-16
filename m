From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: [packaging improvement]: lift `version`, `src`,`rev` one level higher to make it more convenient to override
Date: Sat, 16 Sep 2023 10:49:52 +0000
Message-ID: <255456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255456
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since for me `vscode` on `wayland` is quite unstable as-is (frequent crashes), but for some versions (like `1.82` now) it _always_ crashes on start, I wanted to use an overlay a bit like so:

```nix
    (final: prev: {
      vscode =
        let
          plat = {
            x86_64-linux = "linux-x64";
            x86_64-darwin = "darwin";
            aarch64-linux = "linux-arm64";
            aarch64-darwin = "darwin-arm64";
            armv7l-linux = "linux-armhf";
          }.${prev.system};
        in prev.vscode.overrideAttrs (_: {
          version = "1.81.1";
          src = prev.fetchurl {
            name = "VSCode_${version}_${plat}.tar.gz";
            url = "https://update.code.visualstudio.com/${version}/${plat}/stable";
            # sha256 = "0g49765pnimh107pw3q7dlgd6jcmr5gagsvxrdx8i93mbxb0xm0c";
            sha256 = prev.lib.fakeSha256;
          };
        });
    })
   ...
```

but this doesn't work because the significant variables (like `version`) to be overridden do not appear in `vscode.nix` but as an argument to `callPackage` therein. It should be possible to lift these one level higher and the do `callPackage { ... version = version; ...}` etc.?

Possibly having a simple function for the platform would be good so this boilerplate can be done away with as well?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255456
