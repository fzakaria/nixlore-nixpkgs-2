From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cpu-freq tries to load non-existent module cpufreq_schedutil
Date: Mon, 05 Dec 2022 10:08:38 +0000
Message-ID: <204619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204619
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting the governor (`powerManagement.cpuFreqGovernor`) to `schedutil` on a system supporting it, the responsible module (`nixos/modules/tasks/cpu-freq.nix`) automatically adds `cpufreq_schedutil` to the kernel modules (`boot.kernelModules`), but this is not required. No module with the name `cpufreq_schedutil` exists.

The offending line is located here:
https://github.com/NixOS/nixpkgs/blob/2d10e73416ec1449ef74aeac7faf2cf8c556ff5a/nixos/modules/tasks/cpu-freq.nix#L68

Sorry if I mixed up some terminology in this bug report - I am new to NixOS and still learning.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run a system using the `intel_cpufreq` driver (other drivers might be affected as well)
2. Set the governor to schedutil: `powerManagement.cpuFreqGovernor = "schedutil";`
3. Observe failure to load a non-existent module in the journal: `systemd-modules-load[...]: Failed to find module 'cpufreq_schedutil'`

### Expected behavior
`cpu-freq.nix` should not add `cpufreq_schedutil` to the list of required kernel modules.

### Additional context
For reference, here is the output of `cpupower frequency-info` on the affected (NixOS) system:
```console
$ cpupower frequency-info
analyzing CPU 0:
  driver: intel_cpufreq
  CPUs which run at the same hardware frequency: 0
  CPUs which need to have their frequency coordinated by software: 0
  maximum transition latency: 20.0 us
  hardware limits: 800 MHz - 3.20 GHz
  available cpufreq governors: powersave performance schedutil
  current policy: frequency should be within 800 MHz and 3.20 GHz.
                  The governor "schedutil" may decide which speed to use
                  within this range.
  current CPU frequency: Unable to call hardware
  current CPU frequency: 2.10 GHz (asserted by call to kernel)
  boost state support:
    Supported: yes
    Active: yes
$ lsmod | grep cpufreq
cpufreq_powersave      20480  0
$ journalctl --unit=systemd-modules-load.service -b
<...>
Dec 05 10:38:35 nas-nixos systemd-modules-load[73135]: Failed to find module 'cpufreq_schedutil'
<...>
```
(note: `cpufreq_powersave` is loaded since I was using `powersave` earlier, but then switched to `schedutil`)

I think other configurations might be affected by similar issues - I checked another system (not running NixOS) that uses the `intel_pstate` driver, and it does not use/need any `cpufreq_$governor` modules.
Output of `cpupower frequency-info` on the system using the `intel_pstate` driver:
```console
$ cpupower frequency-info
analyzing CPU 0:
  driver: intel_pstate
  CPUs which run at the same hardware frequency: 0
  CPUs which need to have their frequency coordinated by software: 0
  maximum transition latency:  Cannot determine or is not supported.
  hardware limits: 800 MHz - 4.40 GHz
  available cpufreq governors: performance powersave
  current policy: frequency should be within 800 MHz and 4.40 GHz.
                  The governor "performance" may decide which speed to use
                  within this range.
  current CPU frequency: Unable to call hardware
  current CPU frequency: 4.40 GHz (asserted by call to kernel)
  boost state support:
    Supported: yes
    Active: yes
$ lsmod | grep cpufreq
<no results>
```
The kernel documentation on this is located here: https://www.kernel.org/doc/html/v6.0/admin-guide/pm/intel_pstate.html

### Notify maintainers
(based on recent commits)
@cdepillabout

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11.604.4a8306947aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.11-small"`
 - channels(tobias): `"nixpkgs"`
 - nixpkgs: `/home/<user>/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204619
