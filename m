From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: binaries produced by writeHaskell are killed on startup
Date: Wed, 04 Aug 2021 13:29:50 +0000
Message-ID: <132660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132660
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



```console
$ nix-build -A tests.writers.simple.haskell
$ ./result 
Killed: 9
```

`log stream` shows:

```
2021-08-04 15:26:27.237786+0200 0x431a     Default     0x0                  746    taskgated: (Security) [com.apple.securityd:security_exception] UNIX error exception: 3
2021-08-04 15:26:27.238090+0200 0x431a     Default     0x0                  746    taskgated: no signature for pid=97538 (cannot make code: UNIX[No such process])
```

I suspected code signing at first, but this is `x86_64-darwin` and thus shouldn't be an issue. In the Nix on macOS channel on Matrix, someone suggested it may be a malformed Mach-O binary, Is there maybe something happening in `fixupPhase` by default we are missing here in the writer derivation?

I'd appreciate help from @NixOS/darwin-maintainers here since I can't figure this out.

```yaml
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132660
