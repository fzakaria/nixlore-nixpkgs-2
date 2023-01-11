From: "kilofox" <kilofox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: couchdb3 fails to build on aarch64-linux
Date: Wed, 11 Jan 2023 08:47:10 +0000
Message-ID: <210173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210173
X-GitHub-Login: kilofox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `couchdb3` on aarch64-linux

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/481kvxcdqdxyz23p46x4s6x3fqrjqhfw-apache-couchdb-3.2.2.tar.gz
source root is apache-couchdb-3.2.2
setting SOURCE_DATE_EPOCH to timestamp 1649216098 of file apache-couchdb-3.2.2/version.mk
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
patching script interpreter paths in bin/rebar
bin/rebar: interpreter directive changed from "#!/usr/bin/env escript" to "/nix/store/jridjw3fr442vb1b0lv8wdazr6>
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --spidermonkey-version=91
ERROR: SpiderMonkey 60 is known broken on ARM 64 (aarch64). Use 1.8.5 instead.
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@lostnet

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/7cb0p80kv0hgg6fmbc53zazbh091jfx2-bash-interactive-5.1-p16-dev
copying path '/nix/store/7cb0p80kv0hgg6fmbc53zazbh091jfx2-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.05 (Quokka), 22.05.4338.695b3515251`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210173
