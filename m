From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.gnupg.agent.enableSSHSupport causes error messages when nushell is the default shell
Date: Mon, 02 Jan 2023 19:18:12 +0000
Message-ID: <208791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208791
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. In configuration.nix, set the following:
```nix
programs.gnupg.agent = {
  enable = true;
  enableSSHSupport = true;
};

# Set default shell (nixpkgs-unstable nushell version 0.73.0)
users.defaultShell = pkgs.nushell;
users.defaultUserShell = pkgs.nushell; 
```
Then navigate to a git repo (e.g. nixpkgs) and call
```
git pull
```
### Expected behavior
Git logs and a success message

### Actual behaviour

Nushell prints the following error:
```
Error: nu::parser::shell_outerr (link)

  × The '2>&1' shell operation is 'out+err>' in Nushell.
   ╭─[source:1:1]
 1 │ /nix/store/z1rh7c2h2r485rw3nqim8kixhxxr2yvv-gnupg-2.3.7/bin/gpg-connect-agent --quiet updatestartuptty /bye >/dev/null 2>&1
   ·                                                                                                                        ──┬─
   ·                                                                                                                          ╰── use 'out+err>' instead of '2>&1' in Nushell
   ╰────
  help: Nushell redirection will write all of stdout before stderr.
```
### Notify maintainers

@fpletz @rnhmjoj

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.20221224.dac57a4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208791
