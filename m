From: "VAWVAW" <VAWVAW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sslh: invalid configuration options
Date: Sun, 09 Apr 2023 16:11:58 +0000
Message-ID: <225454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225454
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The nixos configuration under `services.sslh` always produces invalid configuration files. The 

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `services.sslh.enable = true` to your `configuration.nix`
2. activate the system

### Expected behavior
sslh runs with no error.

### Actual behavior
sslh warns that the options "verbose" and "timeout" are unknown.

### Additional context
The options "verbose" and "timeout" should be of type int but are defined as bool and string. When executed, sslh ignores the invalid options

### Notify maintainers
@nagy @pennae @SuperSandro2000 @symphorien 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.23, NixOS, 23.05 (Stoat), 23.05.20230408.d9f759f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/qyyw6dd6lqlhz3cqap31d071cbyh34bf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225454
