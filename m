From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lomo` fails to build on Darwin
Date: Mon, 21 Mar 2022 20:57:21 +0000
Message-ID: <165170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165170
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`lumo` fails to build on Darwin.

### Steps To Reproduce

1. `nix-build -A lumo`

### Expected behavior

Build completes.

### Additional context

Failure log:
```
DEPRECATED: Libs must be qualified, change fipp => fipp/fipp (/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-lumo-1.10.1.drv-0/lumo/deps.edn)
DEPRECATED: Libs must be qualified, change fipp => fipp/fipp (deps.edn)
WARNING: Implicit use of clojure.main with options is deprecated, use -M
java.io.FileInputStream
#'user/write-transit-json
#'user/process-caches
Building production bundle...
Circular dependency: src/js/cljs.js -> src/js/repl.js -> src/js/cljs.js
Circular dependency: src/js/cli.js -> src/js/cljs.js -> src/js/repl.js -> src/js/socketRepl.js -> src/js/cli.js
Circular dependency: src/js/repl.js -> src/js/socketRepl.js -> src/js/repl.js
Circular dependency: src/js/cljs.js -> src/js/repl.js -> src/js/socketRepl.js -> src/js/cljs.js
----> framework => node
----> using provided bundle target/bundle.min.js since noBundle is true
----> monkey patch /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/node.gyp
----> monkey patch /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/src/node.cc
----> monkey patching configure file
----> monkey patch /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/configure.py
----> monkey patch /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/lib/internal/bootstrap/node.js
----> using the after 0.12.5 method of ignoring flags.
----> using the after 5.5.0 method of ignoring flags.
....> ERROR: Failed to find a way to patch node.cc to ignoreFlags
----> startLine = -1 | endLine = -2
----> patched node.cc
----> make
ERROR: Did not find a new enough assembler, install one or build with
       --openssl-no-asm.
       Please refer to BUILDING.md
Missing or stale config.gypi, please run ./configure
make: *** [Makefile:134: config.gypi] Error 1
....> ERROR: The release executable has not been generated. This indicates a failure in the build process. There is likely additional information above.
builder for '/nix/store/9v3zzl8asnbp11pp0yl3a5n1z4zq522a-lumo-1.10.1.drv' failed with exit code 1
error: build of '/nix/store/9v3zzl8asnbp11pp0yl3a5n1z4zq522a-lumo-1.10.1.drv' failed
```

### Notify maintainers

@hlolli 

### Metadata

```yaml
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.4.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(abutler): `"home-manager, nixpkgs-22.05pre360843.3eb07eeafb5"`
 - nixpkgs: `/Users/abutler/.nix-defexpr/channels/nixpkgs`
 - ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165170
