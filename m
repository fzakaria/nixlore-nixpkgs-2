From: "MalteT" <MalteT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `Operation not permitted` from prometheus.exporters.smartctl
Date: Mon, 06 Jun 2022 08:50:31 +0000
Message-ID: <176524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176524
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`prometheus-smartctl-exporter` cannot access my devices. Here's an example log:
```
Jun 05 21:02:22 faunus-ater smartctl_exporter[195740]: [Error] Smartctl open device: /dev/sde failed: Operation not permitted
Jun 05 21:02:22 faunus-ater smartctl_exporter[195740]: [Error] smartctl returned bad data for device /dev/sde
Jun 05 21:02:22 faunus-ater smartctl_exporter[195740]: [Warning] S.M.A.R.T. output reading error: exit status 2
Jun 05 21:02:22 faunus-ater smartctl_exporter[195740]: [Warning] The device error log contains records of errors.
```
I'm almost certain, that the issue is an empty `DeviceAllow=`, as the service runs fine without it, but I'd like a second opinion before sending a PR.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure `services.prometheus` and set `services.prometheus.exporters.smartctl.enable = true`
2. Watch `journalctl -u prometheus-smartctl-exporter`
3. [Optional] Override DeviceAllow list:
    ```nix
    systemd.services."prometheus-smartctl-exporter".serviceConfig.DeviceAllow = lib.mkOverride 10 [
        "block-blkext rw"
        "block-sd rw"
        "char-nvme rw"
    ]
    ```
    The service will work now.

### Expected behavior
`smartctl` should run without errors.

### Additional context
Adding `services.prometheus.exporters.smartctl.devices = [ ... ]` has the same issue, overriding `DeviceAllow` fixes it aswell.
Possible offending code:
https://github.com/NixOS/nixpkgs/blob/d9794b04bffb468b886c553557489977ae5f4c65/nixos/modules/services/monitoring/prometheus/exporters.nix#L193
Not sure why the override is not working, though:
https://github.com/NixOS/nixpkgs/blob/c8c9a5b0218fccadadd5595a8d4960b3153665cc/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix#L53-L61

### Notify maintainers

@mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.2, NixOS, 22.05 (Quokka), 22.05.20220413.ff9efb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176524
