From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build rustdesk with Flutter GUI
Date: Fri, 20 Jan 2023 10:24:21 +0000
Message-ID: <211751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211751
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I can't use rustdesk, because it uses unfree libraries, which are forbidden on my system.

It seem now possible to build it with Flutter.

Upstream issue: https://github.com/rustdesk/rustdesk/issues/900

### Steps To Reproduce
Steps to reproduce the behavior:

```
[davidak@gaming:~]$ nix run nixpkgs#rustdesk
error: Package ‘libsciter-4.4.8.23-bis’ in /nix/store/ld350gbq2w5654yw4q95kxhxp4569zi6-source/pkgs/development/libraries/libsciter/default.nix:40 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "libsciter"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

### Expected behavior

>the open source TeamViewer alternative

### Additional context

https://github.com/rustdesk/rustdesk/commit/f830b395b97358fcccc7cd96ce94fe31fcd42c26
https://github.com/rustdesk/rustdesk/issues/103

I think we have to wait for a new release if the change is already committed to master.

### Notify maintainers
@Leixb

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 22.11 (Raccoon), 22.11.1629.2f9fd351ec3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211751
