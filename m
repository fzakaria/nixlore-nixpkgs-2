From: "lokegustafsson" <lokegustafsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pyspread fails to build
Date: Sun, 28 Mar 2021 17:14:47 +0000
Message-ID: <117896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117896
X-GitHub-Login: lokegustafsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pyspread fails to build with the following log:
```
< many successful and irrelevant lines >
pyspread> adding 'pyspread-1.99.5.dist-info/LICENSE'
pyspread> adding 'pyspread-1.99.5.dist-info/METADATA'
pyspread> adding 'pyspread-1.99.5.dist-info/WHEEL'
pyspread> adding 'pyspread-1.99.5.dist-info/top_level.txt'
pyspread> adding 'pyspread-1.99.5.dist-info/RECORD'
pyspread> removing build/bdist.linux-x86_64/wheel
pyspread> Finished executing setuptoolsBuildPhase
pyspread> glibPreInstallPhase
pyspread> glibPreInstallPhase
pyspread> installing
pyspread> Executing pipInstallPhase
pyspread> /build/pyspread-1.99.5/dist /build/pyspread-1.99.5
pyspread> Processing ./pyspread-1.99.5-py3-none-any.whl
pyspread> Installing collected packages: pyspread
pyspread> Successfully installed pyspread-1.99.5
pyspread> /build/pyspread-1.99.5
pyspread> install: missing destination file operand after '/nix/store/dqga5kh5jvcli4prkh02nzyxxnb608cs-pyspread-1.99.5/share/applications'
pyspread> Try 'install --help' for more information.
```
 To me, it seems like the postInstall hook of [pyspread/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/pyspread/default.nix) is broken:
```
  postInstall = ''
    runHook preInstall
    install -D $out/share/applications
    install -m 644 $desktopItem/share/applications/* $out/share/applications
    runHook postInstall
  '';
```
Specifically, the second line should not be a valid use of `install`? I have no idea why this hasn't been a problem earlier.

Pyspread packager: @AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117896
