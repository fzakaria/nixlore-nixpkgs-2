From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jupyterlab fails to install, giving a collision error
Date: Tue, 16 Nov 2021 17:22:48 +0000
Message-ID: <146277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146277
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to start an environment containing `jupyterlab`, l get this error: 

```
error: builder for '/nix/store/cmszap7yyc8rjqh3zdbd5sq2r49dl3rx-python3-3.8.12-env.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/ib7dzl0k2s42q26r241yy86kpxr60fyz-python3.8-nbclient-0.5.8/bin/jupyter-run' and `/nix/store/55fgahw5l4g69y3gvm300693g8vrjk4w-python3.8-jupyter_client-7.0.6/bin/jupyter-run'
```

### Steps to reproduce

Use this `default.nix`: 

```nix
with import (builtins.fetchGit {
  # Descriptive name to make the store path easier to identify
  name = "nixos-unstable-2021-11-16";
  url = "https://github.com/nixos/nixpkgs/";
  # Commit hash for nixos-unstable as of 2021-05-17
  # `git ls-remote https://github.com/nixos/nixpkgs nixos-unstable`
  ref = "refs/heads/nixos-unstable";
  rev = "931ab058daa7e4cd539533963f95e2bb0dbd41e6"; # 2021-11-16
}) {};
let
  pythonEnv = python38.withPackages (ps: [
    ps.jupyterlab
  ]);
in mkShell {
  packages = [
    pythonEnv
  ];
}
```

Run `nix-shell`. Notice that you get an error about a collision. 

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-20.09.4393.068984c00e0"`
 - channels(jon): `"home-manager, nixpkgs-21.05pre276604.8e1891d5b8d"`
 - nixpkgs: `/home/jon/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146277
