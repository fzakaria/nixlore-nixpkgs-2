From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VS Code: Error about missing `jschardet` when opening menu/file
Date: Fri, 31 Dec 2021 14:10:41 +0000
Message-ID: <152939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152939
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I just updated my personal `flake.lock` to the latest `nixos-21.11`, revision `8a053bc2255659c5ca52706b9e12e76a8f50dbdd`. VS Code has become practically unusable. When I try to open a file, an error pops up on the bottom left about missing module `jschardet`. The `Log (Window)` output shows the full error:
```
[2021-12-31 14:57:42.331] [renderer1] [error] Cannot find module 'jschardet'
Require stack:
- electron/js2c/renderer_init: Error: Cannot find module 'jschardet'
Require stack:
- electron/js2c/renderer_init
    at Module._resolveFilename (internal/modules/cjs/loader.js:934:15)
    at Function.t._resolveFilename (electron/js2c/renderer_init.js:45:859)
    at Module._load (internal/modules/cjs/loader.js:779:27)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12913)
    at Function.t._load (electron/js2c/renderer_init.js:45:307)
    at Module.require (internal/modules/cjs/loader.js:1006:19)
    at require (internal/modules/cjs/helpers.js:88:18)
    at r (vscode-file://vscode-app/nix/store/p4w9h4r2480vmjfcfw5h8nzc61wnkg0s-vscode-1.63.2/lib/vscode/resources/app/out/vs/loader.js:5:101)
    at e.load (vscode-file://vscode-app/nix/store/p4w9h4r2480vmjfcfw5h8nzc61wnkg0s-vscode-1.63.2/lib/vscode/resources/app/out/vs/loader.js:3:11528)
    at e.load (vscode-file://vscode-app/nix/store/p4w9h4r2480vmjfcfw5h8nzc61wnkg0s-vscode-1.63.2/lib/vscode/resources/app/out/vs/loader.js:3:10695)
    at d (vscode-file://vscode-app/nix/store/p4w9h4r2480vmjfcfw5h8nzc61wnkg0s-vscode-1.63.2/lib/vscode/resources/app/out/vs/loader.js:5:10300)
    at Object.errorback (vscode-file://vscode-app/nix/store/p4w9h4r2480vmjfcfw5h8nzc61wnkg0s-vscode-1.63.2/lib/vscode/resources/app/out/vs/loader.js:5:10421)
    at e.triggerErrorback (vscode-file://vscode-app/nix/store/p4w9h4r2480vmjfcfw5h8nzc61wnkg0s-vscode-1.63.2/lib/vscode/resources/app/out/vs/loader.js:3:11059)
    at vscode-file://vscode-app/nix/store/p4w9h4r2480vmjfcfw5h8nzc61wnkg0s-vscode-1.63.2/lib/vscode/resources/app/out/vs/loader.js:3:10765
    at HTMLScriptElement.d (vscode-file://vscode-app/nix/store/p4w9h4r2480vmjfcfw5h8nzc61wnkg0s-vscode-1.63.2/lib/vscode/resources/app/out/vs/loader.js:3:11280)
```
### Steps To Reproduce
Update nixpkgs to latest nixos-21.11, commit `8a053bc2255659c5ca52706b9e12e76a8f50dbdd`. Open a VS Code project (attribute `pkgs.vscode`), try to open some file.

### Expected behavior
No error

### Screenshots
![image](https://user-images.githubusercontent.com/1202014/147827223-e889d310-a2d8-4a16-8fed-c566f7c9dc1f.png)

### Additional context

### Notify maintainers

@eadwu
@Synthetica9
@maxeaubrey
@bobby285271

### Metadata

Looks like my channels are a bit messed up, but I don't use those anyway. VS Code is definitely the `1.63.2` from the nixos-21.11, as I saw the update changelog.
```
$ nix run nixpkgs#nix-info -- -m
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:9:

            1| (import <nixpkgs> {}).stdenv.hostPlatform.system
             |         ^
 - system: `0`
 - host os: `Linux 5.10.88, NixOS, 21.11 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(falco.peijnenburg): `"nixos-19.03-19.03.172762.89e6170b755"`
 - channels(root): `""`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:1:

            1| <nixpkgs>
             | ^
 - nixpkgs: `0`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152939
