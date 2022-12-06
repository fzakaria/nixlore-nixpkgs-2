From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests: shell_interact does not work
Date: Tue, 06 Dec 2022 21:57:00 +0000
Message-ID: <204871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204871
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

`machine.shell_interact()` doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Build the following NixOS test

```nix
import ./make-test-python.nix ({ pkgs, lib, ... }:

{
  name = "shell-interact-fail";
  nodes = {
    node1 = { ... }: {
    };
  };
  testScript = { nodes, ... }: ''
    node1.start()
    node1.shell_interact()
  '';
})
```
2. Find in the output:

```
node1: connected to guest root shell
node1: (connecting took 6.52 seconds)
(finished: waiting for the VM to finish booting, in 6.55 seconds)
node1: Terminal is ready (there is no initial prompt):
node1 # [    6.060601] logrotate[663]: Reading state from file: /var/lib/logrotate.status
node1 # [    6.070366] logrotate[663]: state file /var/lib/logrotate.status does not exist
node1 # [    6.075068] logrotate[663]: Allocating hash table for state file, size 64 entries
node1 # [    6.084429] logrotate[663]: Handling 2 logs
node1 # sh: cannot set terminal process group (-1): Inappropriate ioctl for device
node1 # sh: no job control in this shell
2022/12/06 21:36:21 socat[29] E tcgetattr(0, 0x5555555f8ac0): Inappropriate ioctl for device
(finished: run the VM test script, in 6.59 seconds)
n
```

3. The function is invoked and immediately fails, returning to the non-interactive execution mode, and finally terminating the VM

### Expected behavior

`shell_interact` should drop the user a shell for interacting with the OS in the VM.

### Additional context

`shell_interact` seems to have worked half a year ago (#178533)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.git.ab9ba37df73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204871
