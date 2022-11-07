From: "hmm-well-then" <hmm-well-then@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken Package - "nodePackages.readability-cli-2.4.0"
Date: Mon, 07 Nov 2022 17:17:08 +0000
Message-ID: <200058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200058
X-GitHub-Login: hmm-well-then
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p nodePackages.readability-cli`

### Build log
```
pinpointing versions of dependencies...
patching script interpreter paths in .
./readability-cli/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
./readability-cli/node_modules/escodegen/bin/esgenerate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
./readability-cli/node_modules/escodegen/bin/escodegen.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
./readability-cli/node_modules/acorn-globals/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
./readability-cli/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
./readability-cli/node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
./readability-cli/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
./readability-cli/readable.ts: unsupported interpreter directive "#!/usr/bin/env -S deno run --allow-net --allow-read --allow-write --allow-env=HTTPS_PROXY,LC_ALL,LC_MESSAGES,LANG,LANGUAGE --no-prompt --no-check" (set dontPatchShebangs=1 and handle shebang patching yourself)
error: builder for '/nix/store/2cl96j5ywkznw24wx626lr49lcvwp4gd-readability-cli-2.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > pinpointing versions of dependencies...
       > patching script interpreter paths in .
       > ./readability-cli/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
       > ./readability-cli/node_modules/escodegen/bin/esgenerate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
       > ./readability-cli/node_modules/escodegen/bin/escodegen.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
       > ./readability-cli/node_modules/acorn-globals/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
       > ./readability-cli/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
       > ./readability-cli/node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
       > ./readability-cli/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/b51np2s730v8xa5pnbjiih1dm9vf7325-nodejs-14.20.1/bin/node"
       > ./readability-cli/readable.ts: unsupported interpreter directive "#!/usr/bin/env -S deno run --allow-net --allow-read --allow-write --allow-env=HTTPS_PROXY,LC_ALL,LC_MESSAGES,LANG,LANGUAGE --no-prompt --no-check" (set dontPatchShebangs=1 and handle shebang patching yourself)
       For full logs, run 'nix log /nix/store/2cl96j5ywkznw24wx626lr49lcvwp4gd-readability-cli-2.4.0.drv'.
```
### Additional context
Seems like it's tied to deno. Also, it builds with yarn2nix just not node2nix.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.5, NixOS, 22.05 (Quokka), 22.05.3935.b3a8f7ed267`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(user): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200058
