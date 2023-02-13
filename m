From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn2nix: mkYarnPackage: ln: failed to create symbolic link - File exists
Date: Mon, 13 Feb 2023 18:06:14 +0000
Message-ID: <216200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216200
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yarn2nix.mkYarnPackage` fails at creating the symlink because of a filename collision

https://github.com/NixOS/nixpkgs/blob/3865c1767bb117eebdd233e0e56b82b66c828dce/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L345

### Reproduce

```sh
cd nixpkgs
git fetch https://github.com/milahu/nixpkgs yarn2nix-bug-repro-ln-failed:yarn2nix-bug-repro-ln-failed --depth 7
git checkout yarn2nix-bug-repro-ln-failed
git checkout HEAD^ # make it fail
nix-build . -A gdbgui
```

error:

```
ln: failed to create symbolic link 'node_modules/gdbgui/gdbgui': File exists
```

### Quickfix

ignore the error, assume both folders are identical

```diff
-        ln -s "deps/${pname}" "node_modules/${pname}"
+        ln -s "deps/${pname}" "node_modules/${pname}" || true
```

### Maintainers

git blame: @WilliButz @moretea 

### Metadata

nixpkgs version 2b34f950744ce16fa7e97dad362cda680f59fa4b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216200
