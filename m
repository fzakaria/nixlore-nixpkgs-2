From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.quazip: 0.9.1 -> 1.1
Date: Mon, 18 Jan 2021 18:09:07 +0000
Message-ID: <103254.c762401603@nixpkgs.nixlore.dev>
In-Reply-To: <103254@nixpkgs.nixlore.dev>
References: <103254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103254#issuecomment-762401603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 103254` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- gmic-qt-krita
- quazip_qt4

  2 packages failed to build and already failed to build on hydra master:

- keepassxc: log https://termbin.com/e9qp <https://termbin.com/e9qp>
- nomacs: log https://termbin.com/8y4t <https://termbin.com/8y4t>

3 packages built:

- libsForQt5.quazip (libsForQt512.quazip)
- libsForQt514.quazip
- libsForQt515.quazip

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

keepassxc:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern '/usr/local/bin' doesn't match anything in file 'CMakeLists.txt'
substituteStream(): WARNING: pattern '/usr/local/share/man' doesn't match anything in file 'CMakeLists.txt'
```
Please check the offending substituteInPlace for typos or changes in source.
warning: build-tools-in-build-inputs
pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/keepassx/community.nix:95:3:
```
   |
95 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: missing-phase-hooks
`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/misc/keepassx/community.nix:85:3:
```
   |
85 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/keepassx/community.nix:127:5:
```
    |
127 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
