From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovide failes in mixed glibc configuration
Date: Fri, 15 Apr 2022 09:30:57 +0000
Message-ID: <168769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168769
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If you run NixOS 21.11 which uses glibc version 2.33 and want to run neovide from nixon-unstabled which is compiled with glibc version 2.34, then neovide failes to start.

Glibc 2.34 was introduced with https://github.com/NixOS/nixpkgs/pull/133431

### Steps To Reproduce

```
$ neovide --nofork
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: CreationErrors([OsError("Could not create EGL display object"), OsError("`glXQueryExtensionsString` found no glX extensions")])', src/window/mod.rs:331:10
```

### Expected behavior

The application starts.

### Notify maintainers

I am the maintainer.

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2-xanmod1-tt, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/store/l5lbpfccaxn6scvkaawj5hhi13if8d6q-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168769
