From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdot: crashes when used from a buildEnv
Date: Fri, 10 Feb 2023 10:58:45 +0000
Message-ID: <215675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215675
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `xdot` attribute doesn't seem to be properly wrapped and fails to find its python dependencies when used through a `buildEnv` (e.g. `environment.systemPackages`)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try `nix-shell -p xdot --command xdot` and it works fine
2. Try `nix-shell xdot-shell.nix --command xdot` with `buildEnv`-based `xdot-shell.nix` attached below, and it fails with `ValueError: Namespace Gtk not available`

### Expected behavior

That `xdot` works regardless

---
```nix
# xdot-shell.nix
with (import <nixpkgs> { });

let
  env = buildEnv {
    name = "could-be-system-path";
    paths = [ xdot ];
  };
in

mkShell {
  packages = [ env ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215675
