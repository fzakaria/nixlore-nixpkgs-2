From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEmscriptenPackage fails due to cache.lock
Date: Wed, 04 Oct 2023 09:52:36 +0000
Message-ID: <258966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258966
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
using buildEmscriptenPackage from flake [from docs](https://github.com/NixOS/nixpkgs/blob/7239f0198ed7d22327d54af90b390aee2fbd5b27/doc/languages-frameworks/emscripten.section.md?plain=1#L23) fails due to cache.lock



### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run github:lizelive/minetest-nix/bug-report/emsripten-lock`

another repro (but has different error so idk whats going on)
1. `nix build nixpkgs#emscriptenPackages.xmlmirror`

### Expected behavior
run webserver

### Screenshots
```
[lizelive@reese:~]$ nix run github:lizelive/minetest-nix/bug-report/emsripten-lock
error: builder for '/nix/store/l5lhdlvagaxc98z479q1x550pdkb4aq5-xmlmirror.drv' failed with exit code 2;
       last 10 log lines:
       >   File "/nix/store/lszbak7w3k1jmx3cm3qb2qzillsib71v-emscripten-3.1.24/share/emscripten/tools/cache.py", line 62, in lock
       >     self.acquire_cache_lock(reason)
       >   File "/nix/store/lszbak7w3k1jmx3cm3qb2qzillsib71v-emscripten-3.1.24/share/emscripten/tools/cache.py", line 41, in acquire_cache_lock
       >     self.filelock.acquire(60)
       >   File "/nix/store/lszbak7w3k1jmx3cm3qb2qzillsib71v-emscripten-3.1.24/share/emscripten/tools/filelock.py", line 278, in acquire
       >     self._acquire()
       >   File "/nix/store/lszbak7w3k1jmx3cm3qb2qzillsib71v-emscripten-3.1.24/share/emscripten/tools/filelock.py", line 391, in _acquire
       >     fd = os.open(self._lock_file, open_mode)
       > PermissionError: [Errno 13] Permission denied: '/nix/store/lszbak7w3k1jmx3cm3qb2qzillsib71v-emscripten-3.1.24/share/emscripten/cache/cache.lock'
       > make: *** [Makefile.emEnv:19: fastXmlLint] Error 1
       For full logs, run 'nix log /nix/store/l5lhdlvagaxc98z479q1x550pdkb4aq5-xmlmirror.drv'.
error: 1 dependencies of derivation '/nix/store/cfanxcqqhmqnjf6ydlwvdh6njnv3i214-hello.drv' failed to build
```

### Additional context
on unstable, emcc always fails.
on 23.05  emcc works.

### Notify maintainers

@RaitoBezarius  @qknight @matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[lizelive@reese:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.20230927.5cfafa1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - channels(lizelive): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258966
