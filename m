From: "crazazy" <crazazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFirefoxAddon sends deprecated hashes to fetchurl
Date: Fri, 28 Jul 2023 19:58:48 +0000
Message-ID: <245949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245949
X-GitHub-Login: crazazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`fetchFirefoxAddon` tries to send (empty) md5 hashes to fetchurl, which doesn't accept md5 hashes it seems

### Steps To Reproduce
Steps to reproduce the behavior:
enter the following command:
```shell
nix-build https://github.com/nix-community/NUR/archive/c7fd6c107945e7bb4f98fcd8292c9737cc9aaad9.tar.gz -A repos.crazazy.firefox-addons.old-reddit-redirect --arg pkgs 'import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/5da131bd94a160d543342e4182fdc0e041d0f024.tar.gz") {}'
```
### Expected behavior
The firefox plugin builds successfully

### Actual behaiviour
```
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'old-reddit-redirect'
         whose name attribute is located at /nix/store/mridhi3xvv93b1m1mj71xgq50d47rsp3-source/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'args' of derivation 'old-reddit-redirect'

         at /nix/store/mridhi3xvv93b1m1mj71xgq50d47rsp3-source/pkgs/stdenv/generic/make-derivation.nix:328:7:

          327|       builder = attrs.realBuilder or stdenv.shell;
          328|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
             |       ^
          329|       inherit stdenv;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'md5'

       at /nix/store/mridhi3xvv93b1m1mj71xgq50d47rsp3-source/pkgs/build-support/fetchurl/default.nix:41:1:

           40|
           41| { # URL to fetch.
             | ^
           42|   url ? ""

```
### Notify maintainers
@Luis-Hebendanz @amarshall

### Metadata
git revision tags of both NUR and nixpkgs are in the command given above
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245949
