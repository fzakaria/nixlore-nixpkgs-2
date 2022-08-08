From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iosevka-comfy no longer builds after upgrade to 0.3.1
Date: Mon, 08 Aug 2022 07:20:59 +0000
Message-ID: <185633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185633
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. check out latest nixos-unstable (f44884060cb94240efbe55620f38a8ec8d9af601)
2. build *iosevka-comfy.comfy* using `nix build .#iosevka-comfy.comfy` or `nix-build . -A iosevka-comfy.comfy`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/8k7893693wqpnfi8s0c9bv8mh2kjicxz-iosevka-15.5.2.tar.gz
source root is Iosevka-15.5.2
setting SOURCE_DATE_EPOCH to timestamp 1656159437 of file Iosevka-15.5.2/verdafile.js
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building

Error: Error [ERR_MODULE_NOT_FOUND]: Cannot find module '/build/Iosevka-15.5.2/font-src/index' imported from /nix/store/b90gfjqlcsrm566fj601im22gbd8685j-iosevka-15.5.2/lib/node_modules/iosevka/node_modules/verda/lib/actions/nodejs/nodejs-call-process.js
Did you mean to import /build/Iosevka-15.5.2/font-src/index.js?
    at new NodeError (internal/errors.js:322:7)
    at finalizeResolution (internal/modules/esm/resolve.js:318:11)
    at moduleResolve (internal/modules/esm/resolve.js:776:10)
    at Loader.defaultResolve [as _resolve] (internal/modules/esm/resolve.js:887:11)
    at Loader.resolve (internal/modules/esm/loader.js:89:40)
    at Loader.getModuleJob (internal/modules/esm/loader.js:242:28)
    at Loader.import (internal/modules/esm/loader.js:177:28)
    at importModuleDynamically (internal/modules/cjs/loader.js:1028:27)
    at exports.importModuleDynamicallyCallback (internal/process/esm_loader.js:30:14)
    at process.<anonymous> (/nix/store/b90gfjqlcsrm566fj601im22gbd8685j-iosevka-15.5.2/lib/node_modules/iosevka/node_modules/verda/lib/actions/nodejs/nodejs-call-process.js:17:52) {
  code: 'ERR_MODULE_NOT_FOUND'
}
    at ChildProcess.<anonymous> (/nix/store/b90gfjqlcsrm566fj601im22gbd8685j-iosevka-15.5.2/lib/node_modules/iosevka/node_modules/verda/lib/actions/nodejs/command.js:53:31)
    at ChildProcess.emit (events.js:400:28)
    at emit (internal/child_process.js:935:14)
    at processTicksAndRejections (internal/process/task_queues.js:83:21)
```
### Additional context
It was working up until #181633 got merged

### Notify maintainers
@nagy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.11 (Raccoon), 22.11.20220804.10db1c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `""`
 - channels(vlaci): `""`
 - nixpkgs: `/nix/store/gkwgfc8mhn9p5n529dy1pgvzcvxf1qbl-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185633
