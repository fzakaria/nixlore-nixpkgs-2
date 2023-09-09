From: "ahmedelgabri" <ahmedelgabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Neomutt on x86_64-darwin
Date: Sat, 09 Sep 2023 12:54:38 +0000
Message-ID: <254235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254235
X-GitHub-Login: ahmedelgabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build neomutt, I tested using `shell.nix` because I didn't know how to do overrides from the CLI
```nix
with import <nixpkgs>
{
  overlays = [
    (_: prev: {
      notmuch = prev.notmuch.override {
        withEmacs = false;
      };
    })
  ];
};
mkShell {
  # name = "";
  buildInputs = [
    (neomutt.override {
      enableLua = true;
    })
  ];
}
```
### Build log

[error.log](https://github.com/NixOS/nixpkgs/files/12565715/error.log)

### Additional context

The fix on #253082 only fixed `darwin-aarch64`, it was [suggested](https://github.com/NixOS/nixpkgs/issues/232074#issuecomment-1712499053) that it could be fixed by adding `memstreamHook` into `nativeBuildInputs`. I just tested this and it's still broken

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `""`
 - channels(ahmed): `""`
 - nixpkgs: `/nix/store/z5r8imp4q5wjfl58d064rwm20cym02c0-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254235
