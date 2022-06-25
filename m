From: "dbarrosop" <dbarrosop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urllib3 broken in darwin-aarch64
Date: Sat, 25 Jun 2022 08:08:09 +0000
Message-ID: <178954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178954
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Due to commit https://github.com/NixOS/nixpkgs/commit/292269900315d5b952a99ec95aa4ccfc099952e0 urllib3 is broken on darwin-aarch64

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.python310Packages.urllib3`

### Expected behavior

Package should work like it used to prior to that commit

### Screenshots

```
$ nix-env -iA nixpkgs.python310Packages.urllib3
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
replacing old 'python3.10-urllib3-1.26.9'
installing 'python3.10-urllib3-1.26.9'
error: Package ‘python3.10-pyopenssl-22.0.0’ in /nix/store/xym41kzvwzfp8amdxrqk3fqz0vq4fqm7-nixpkgs/nixpkgs/pkgs/development/python-modules/pyopenssl/default.nix:73 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

### Additional context

N/A

### Notify maintainers

@SuperSandro2000 @jonringer 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.34 MiB download, 2.06 MiB unpacked):
  /nix/store/ja4i3arjc9mi56lqlcm21xhdbzr5qa7i-bash-interactive-5.1-p16-dev
  /nix/store/kqq0a2hmafs7sjlixvkdw81blqs8758k-bash-interactive-5.1-p16-doc
copying path '/nix/store/kqq0a2hmafs7sjlixvkdw81blqs8758k-bash-interactive-5.1-p16-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/ja4i3arjc9mi56lqlcm21xhdbzr5qa7i-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(dbarroso): `"darwin, home-manager, nixpkgs"`
 - nixpkgs: `/Users/dbarroso/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178954
