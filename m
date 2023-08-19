From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bpftune crashes when suspending
Date: Sat, 19 Aug 2023 08:17:16 +0000
Message-ID: <250137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250137
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When the computer suspends bpftune crashes.

### Steps To Reproduce
Press the power button to suspend the laptop.
The bpftune service stops.

### Additional context
```
❯ journalctl -u bpftune.service
Aug 19 10:10:50 nixos-dell systemd[1]: Started BPF-based auto-tuning of system parameters.
Aug 19 10:10:50 nixos-dell bpftune[7957]: bpftune works fully
Aug 19 10:10:50 nixos-dell bpftune[7957]: bpftune supports per-netns policy (via netns cookie)
Aug 19 10:11:41 nixos-dell bpftune[7957]: ring_buffer__poll: Interrupted system call
Aug 19 10:11:43 nixos-dell systemd[1]: bpftune.service: Deactivated successfully.
Aug 19 10:11:43 nixos-dell systemd[1]: bpftune.service: Consumed 4.180s CPU time, no IO, no IP traffic.

```
### Notify maintainers

 @NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.8, NixOS, 23.11 (Tapir), 23.11.20230805.5faab29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/run/current-system/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250137
