From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nitter fails to launch since OpenSSL defaults to 3.0
Date: Thu, 15 Sep 2022 10:52:57 +0000
Message-ID: <191314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191314
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nitter` fails to launch since 0565276a075531b6dad21171de459473dd5e6a27.

### Steps To Reproduce

```
$ nix run "github:NixOS/nixpkgs?rev=0565276a075531b6dad21171de459473dd5e6a27#nitter"
dynlib.nim:67            raiseInvalidLibrary
Error: unhandled exception: could not find symbol: SSL_library_init [LibraryError]
```

### Expected behavior

`nitter` doesn't complain about invalid library.

```
$ nix run "github:NixOS/nixpkgs?rev=ba9281ba740590f346fa1861232771a9473f7b86#nitter"
io.nim:759               open
Error: unhandled exception: cannot open: ./nitter.conf [IOError]
```

### Screenshots

N/A

### Additional context

N/A

### Notify maintainers

@erdnaxe

### Metadata

  - system: `"x86_64-linux"`
 - host os: `Linux 5.19.8, NixOS, 22.11 (Raccoon), 22.11.20220913.ffd1309`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(one6th): `"latest"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191314
