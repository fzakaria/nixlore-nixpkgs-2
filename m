From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang14: missing clang-tools-extra (clang-tidy, clangd, ...)
Date: Fri, 01 Apr 2022 16:07:02 +0000
Message-ID: <166833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166833
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

llvmPackages_14.clang-unwrapped no longer contains the clang-tools-extra utilities.  Logs suggest they are no longer built, even though we do symlink their source into the tree.  Likely something here has changed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix build nixpkgs#llvmPackages_14.clang-unwrapped -o c14u`
2. `$ nix build nixpkgs#llvmPackages_13.clang-unwrapped -o c13u`
3. Compare what's installed in `c14u/bin` and `c13u/bin`
4. Compare logs to see clang-tools-extra is no longer built: `$ vim -d <(nix log ./c13u) <(nix log ./c14u)` (modify to use your editor/tool of choice)

### Expected behavior

clang-tools-extra be built and the tools installed/available.

### Additional context

cc #165701 .

### Notify maintainers

@lovek323 @7c6f434c @dtzWill @primeos

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0, NixOS, 22.05 (Quokka), 22.05pre365448.1063244793d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220330_2252272`
 - channels(will): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166833
