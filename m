From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodePackages.readability-cli
Date: Thu, 06 Apr 2023 04:40:09 +0000
Message-ID: <224943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224943
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p nodePackages.readability-cli`

### Build log
```
this derivation will be built:
  /nix/store/zq95hlf092wajh16x66j39f9xlpn5iqz-readability-cli-2.4.2.drv
building '/nix/store/zq95hlf092wajh16x66j39f9xlpn5iqz-readability-cli-2.4.2.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
installing
unpacking source archive /nix/store/7p4vib8rgwfpy1dn60crynn4jw9j6h0q-readability-cli-2.4.2.tgz
...
unpacking source archive /nix/store/4zi6x5plmi33wli7xpv8h8ddd5xvg578-yargs-parser-21.1.1.tgz
pinpointing versions of dependencies...
patching script interpreter paths in .
./readability-cli/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/mldqcwj80jlcpi8g7bicknq7pxw4sqz9-nodejs-18.12.1/bin/node"
./readability-cli/readable.ts: unsupported interpreter directive "#!/usr/bin/env -S deno run --allow-net --allow-read --allow-write --allow-env=HTTPS_PROXY,LC_ALL,LC_MESSAGES,LANG,LANGUAGE --no-prompt --no-check --" (set dontPatchShebangs=1 and handle shebang patching yourself)
error: builder for '/nix/store/zq95hlf092wajh16x66j39f9xlpn5iqz-readability-cli-2.4.2.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/lqgmqckri6q9xh40scblsi25iclvscs1-xml-name-validator-4.0.0.tgz
       > unpacking source archive /nix/store/ga9hrinfwa3l82avx4ka6ns352s298h8-xmlchars-2.2.0.tgz
       > unpacking source archive /nix/store/fsipg6q33kl9s8dw2jrlb4j9ng8yz869-y18n-5.0.8.tgz
       > unpacking source archive /nix/store/4aznbgn0ysywd3yxbhnan1x9mzn4lvq0-yallist-4.0.0.tgz
       > unpacking source archive /nix/store/hncv75isfl3gq086xg3pqj7v9v0hwri4-yargs-17.6.2.tgz
       > unpacking source archive /nix/store/4zi6x5plmi33wli7xpv8h8ddd5xvg578-yargs-parser-21.1.1.tgz
       > pinpointing versions of dependencies...
       > patching script interpreter paths in .
       > ./readability-cli/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/mldqcwj80jlcpi8g7bicknq7pxw4sqz9-nodejs-18.12.1/bin/node"
       > ./readability-cli/readable.ts: unsupported interpreter directive "#!/usr/bin/env -S deno run --allow-net --allow-read --allow-write --allow-env=HTTPS_PROXY,LC_ALL,LC_MESSAGES,LANG,LANGUAGE --no-prompt --no-check --" (set dontPatchShebangs=1 and handle shebang patching yourself)
       For full logs, run 'nix log /nix/store/zq95hlf092wajh16x66j39f9xlpn5iqz-readability-cli-2.4.2.drv'.
```
### Additional context

Seems like it's caused by https://github.com/NixOS/nixpkgs/issues/77539 .

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.104, NixOS, 22.11 (Raccoon), 22.11.20230328.5b7cd5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224943
