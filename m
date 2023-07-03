From: "ErinvanderVeen" <ErinvanderVeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree-sitter fails to build with webUISupport set to true
Date: Mon, 03 Jul 2023 15:51:38 +0000
Message-ID: <241304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241304
X-GitHub-Login: ErinvanderVeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
webUISupport is needed for the `tree-sitter playground` command. However, enabling this flag fails the tree-sitter build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `cd` to your favorite checkout of nixpkgs
2. run `nix-build -E 'with (import ./default.nix {}); tree-sitter.override { webUISupport = true; }'`

### Expected behavior
A successful build.

### Screenshots
I'll give you a section of the build log instead:
```
  File "/nix/store/h0m18s9pb6y3n38vyxfcnxswqi8n28ap-emscripten-3.1.42/share/emscripten/emcc.py", line 548, in get_js_sym_info
    with filelock.FileLock(cache.get_path(cache.get_path('symbol_lists.lock'))):
  File "/nix/store/h0m18s9pb6y3n38vyxfcnxswqi8n28ap-emscripten-3.1.42/share/emscripten/tools/filelock.py", line 330, in __enter__
    self.acquire()
  File "/nix/store/h0m18s9pb6y3n38vyxfcnxswqi8n28ap-emscripten-3.1.42/share/emscripten/tools/filelock.py", line 278, in acquire
    self._acquire()
  File "/nix/store/h0m18s9pb6y3n38vyxfcnxswqi8n28ap-emscripten-3.1.42/share/emscripten/tools/filelock.py", line 391, in _acquire
    fd = os.open(self._lock_file, open_mode)
PermissionError: [Errno 13] Permission denied: '/nix/store/h0m18s9pb6y3n38vyxfcnxswqi8n28ap-emscripten-3.1.42/share/emscripten/cache/symbol_lists.lock'
/nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
```

### Notify maintainers
@Profpatsch 
@oxalica 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.33, NixOS, 23.05 (Stoat), 23.05.20230614.ddf4688`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(erin): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241304
