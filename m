From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spurious assertion about ostensibly-false programs.zsh.enable
Date: Sun, 04 Jun 2023 11:13:15 +0000
Message-ID: <235915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235915
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When upgrading to 23.05, I can not build the system configuration closure for my system named "gloria". It complains that `programs.zsh.enable` is not set to true, but the value _is_ set to true, as can be seen in the repro section.

### Steps To Reproduce

I'm not sure this can be reproduced without sharing my entire config, which I can't due to confidentiality stuff, but here's a REPL session that shows what I'm referring to:
```nix
let
  cfg = nixosConfigurations.gloria;
  pkgs = cfg.pkgs;
  lib = pkgs.lib;
  config = cfg.config;
in {
  anyAssertions = lib.findFirst (a: a.assertion == false) "none" config.assertions;
  shellAssertionsForUsers = lib.findFirst (a: a == false) "none"  (lib.flatten (cfg.pkgs.lib.mapAttrsToList
    (name: user:
      (map (shell: (user.shell == pkgs.${shell}) -> (config.programs.${shell}.enable == true)) [
        "fish"
        "xonsh"
        "zsh"
      ]))
    cfg.config.users.users
  ));
  programZshEnable = config.programs.zsh.enable;
  asfShell = config.users.users.asf.shell;
}
# Results in:
{ 
  anyAssertions = "none"; 
  asfShell = «derivation /nix/store/y2yp5zy29yf30ix3i2xcpbxqw5z36msq-zsh-5.9.drv»; 
  programZshEnable = true; 
  shellAssertionsForUsers = "none"; 
}
```
However, evaluatig the top-level build closure for that system:
```
nix-repl> nixosConfigurations.gloria.config.system.build.toplevel
error:
       Failed assertions:
       - users.users.asf.shell is set to zsh, but
       programs.zsh.enable is not true. This will cause the zsh
       shell to lack the basic nix directories in its PATH and might make
       logging in as that user impossible. You can fix it with:
       programs.zsh.enable = true;
«derivation
```
### Expected behavior

The system closure should build without that assertion firing.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.112, NixOS, 22.11 (Raccoon), 22.11.20230526.75f2167`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/store/0a9mxx52l6y6smb1jpnc6b6m78mac3l8-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235915
