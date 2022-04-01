From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clarify that nixos-rebuild's --target-host doesn't cause cross compilation
Date: Fri, 01 Apr 2022 17:07:33 +0000
Message-ID: <166838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166838
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to use `nixos-rebuild` with `--target-host` to install onto a remote host.  Fails at what I think is the last hurdle.

Here's the end of the output:
```console
copying path '/nix/store/y4wx0h1vad0k20njmhxr6s0i3bx8hy7y-system-units' to 'ssh://root@standus'...
copying path '/nix/store/6f97przhzd9l3p4xciqlmmgi0mhk8gv2-user-units' to 'ssh://root@standus'...
copying path '/nix/store/mr72r6vr69gncnn3p86504135c3k6s4p-etc' to 'ssh://root@standus'...
copying path '/nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe' to 'ssh://root@standus'...
/nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration: line 3: use: command not found
/nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration: line 4: use: command not found
/nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration: line 5: syntax error near unexpected token `('
/nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration: line 5: `use File::Path qw(make_path);'
warning: error(s) occurred while switching to the new configuration
```
### Steps To Reproduce
Steps to reproduce the behavior:
`NIXOS_CONFIG=<cfg> nixos-rebuild --target-host root@host switch`

### Expected behavior
New system installed on remote machine.

### Additional context
Command was run on a x86-64, target host is an i686.

Trying to do this, I had previously encountered bug #159082 which I worked around as I described in that issue.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
jia:~/nixos$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.182, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336755.efea022d6fe, nixos-unstable-22.05pre358986.062a0c5437b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166838
