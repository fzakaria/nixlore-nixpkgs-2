From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: numpy tests stuck when using amd-blis and amd-libflame
Date: Tue, 19 Oct 2021 15:23:03 +0000
Message-ID: <142226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142226
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I cannot instantiate a shell when using `numpy` with `amd-blis` and `amd-libflame` as BLAS/LAPACK providers.

### Steps To Reproduce
You can run `nix-shell` with the following `shell.nix`:
```nix
let
  pkgs = import <nixpkgs> {
    config = {
      allowUnfree = true;
    };
    overlays = [
      (self: super: {
        blas = super.blas.override {
          blasProvider = self.amd-blis;
        };
        lapack = super.lapack.override {
          lapackProvider = self.amd-libflame;
        };
      })
    ];
  };
in
pkgs.mkShell {
  name = "test";
  nativeBuildInputs = with pkgs; [
    amd-blis
    amd-libflame
    python3.pkgs.numpy
  ];
  buildInputs = with pkgs; [
  ];
}
```
### Notify maintainers

@fridh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05.3801.83667ff60a8 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3801.83667ff60a8, nixos-unstable-21.11pre323695.9aeeb7574fb"`
 - channels(roberto): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142226
