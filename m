From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discussion about PIE and golang
Date: Sat, 21 Jan 2023 15:34:19 +0000
Message-ID: <211951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211951
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, pkgsMusl.rclone fails to build:

```
/nix/store/dbgdbpda30rscjlps73glkgz3w8gqszp-binutils-2.39/bin/ld: /build/go-link-354073529/go.o: warning: relocation in read-only section `.gopclntab'
/nix/store/dbgdbpda30rscjlps73glkgz3w8gqszp-binutils-2.39/bin/ld: warning: creating DT_TEXTREL in a PIE
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
?       github.com/rclone/rclone        [no test files]
@nix { "action": "setPhase", "phase": "installPhase" }
installing
/nix/store/khv74mid5pm7b24ji369psdvdi3bjqgj-stdenv-linux/setup: line 113: 16821 Segmentation fault      (core dumped) $out/bin/rclone genautocomplete $shell rclone.$shell
/nix/store/khv74mid5pm7b24ji369psdvdi3bjqgj-stdenv-linux/setup: line 129: pop_var_context: head of shell_variables not a function context
```

Or rather, it builds, but produces a faulty binary that segfaults later on.

From my research, this happens when the external linker defaults to PIE while golang defaults to non-PIE, which is the case in pkgsMusl (but not in the normal glibc package set, since the pie hardening flag is disabled there).

Our options are adding `hardeningDisable = [ "pie" ];` to buildGoModule or [patching go to set the default buildmode to PIE](https://github.com/NixOS/nixpkgs/commit/73e05c425713aab7e06de8b3fcd6bf74cd2ed0e9)

What do you think?

CC @zowoq @superherointj

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211951
