From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEnv: collision not ignored with `ignoreCollisions` when a file collides with 2 directories
Date: Wed, 06 Sep 2023 15:09:08 +0000
Message-ID: <253644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253644
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When 2 different derivations contain the same directory and a third derivation contains a regular file of the same path, `buildEnv` fails with `not a directory` even when `ignoreCollisions = true`

### Steps To Reproduce

```nix
buildEnv {
  name = "env";
  ignoreCollisions = true;
  paths = [
    (runCommand "directory1" { } ''
      mkdir -p $out/foo
    '')
    (runCommand "directory2" { } ''
      mkdir -p $out/foo
    '')
    (runCommand "file" { } ''
      mkdir -p $out
      touch $out/foo
    '')
  ];
}
```

```
error: not a directory: `/nix/store/7zdm30zvpfiqf3gs51ryqpdak6v6r967-file/foo'
```

### Expected behavior

`buildEnv` builds successfully with a warning

### Notify maintainers

pinging a few people that touched `buildEnv` semi-recently: @Artturin @roberth @ggPeti @Ericson2314 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.11 (Tapir), 23.11.20230902.e569908`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `""`
 - channels(figsoda): `""`
 - nixpkgs: `/nix/store/wl5m5xfayd69ycyspzyd4rilfgl6wmh0-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253644
