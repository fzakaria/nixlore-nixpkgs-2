From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smartctl_exporter ignores nvme devices by default
Date: Tue, 10 Jan 2023 13:20:55 +0000
Message-ID: <210041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210041
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

smartctl_exporter is completely silent in its metrics about NVMe devices:

```
$ curl -s http://127.0.0.1:9633/metrics | grep nvme
$ curl -s http://127.0.0.1:9633/metrics | grep sda | head -1
smartctl_device{ata_additional_product_id="unknown",ata_version="ACS-4 (minor revision not indicated)",device="sda",firmware_version="SN03",form_factor="3.5 inches",interface="sat",model_family="Seagate Exos X16",model_name="ST16000NM001G-2KK103",protocol="ATA",sata_version="SATA 3.3",serial_number="ZL2PVCR3"} 1
$ ls -l /dev/sda /dev/nvme0*
crw------- 1 root root 249, 0 Jan 10 00:35 /dev/nvme0
brw-rw---- 1 root disk 259, 0 Jan 10 00:35 /dev/nvme0n1
brw-rw---- 1 root disk 259, 1 Jan 10 00:35 /dev/nvme0n1p1
brw-rw---- 1 root disk 259, 2 Jan 10 00:35 /dev/nvme0n1p2
brw-rw---- 1 root disk   8, 0 Jan 10 00:35 /dev/sda
```

When you look at its log, you can see that it complains about being unable to open the device:

```
# journalctl -u prometheus-smartctl-exporter.service | tail
Jan 10 13:59:05 howl smartctl_exporter[3692782]: ts=2023-01-10T12:59:05.238Z caller=readjson.go:155 level=error msg="Smartctl open device: /dev/nvme0 failed: Permission denied"
Jan 10 13:59:28 howl smartctl_exporter[3692782]: ts=2023-01-10T12:59:28.883Z caller=readjson.go:69 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
Jan 10 13:59:28 howl smartctl_exporter[3692782]: ts=2023-01-10T12:59:28.883Z caller=readjson.go:123 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
Jan 10 13:59:28 howl smartctl_exporter[3692782]: ts=2023-01-10T12:59:28.883Z caller=readjson.go:155 level=error msg="Smartctl open device: /dev/nvme0 failed: Permission denied"
Jan 10 13:59:54 howl smartctl_exporter[3692782]: ts=2023-01-10T12:59:54.804Z caller=readjson.go:69 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
Jan 10 13:59:54 howl smartctl_exporter[3692782]: ts=2023-01-10T12:59:54.804Z caller=readjson.go:123 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
Jan 10 13:59:54 howl smartctl_exporter[3692782]: ts=2023-01-10T12:59:54.804Z caller=readjson.go:155 level=error msg="Smartctl open device: /dev/nvme0 failed: Permission denied"
Jan 10 14:00:54 howl smartctl_exporter[3692782]: ts=2023-01-10T13:00:54.801Z caller=readjson.go:69 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
Jan 10 14:00:54 howl smartctl_exporter[3692782]: ts=2023-01-10T13:00:54.801Z caller=readjson.go:123 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
Jan 10 14:00:54 howl smartctl_exporter[3692782]: ts=2023-01-10T13:00:54.801Z caller=readjson.go:155 level=error msg="Smartctl open device: /dev/nvme0 failed: Permission denied"
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have an nvme device
2. Set `prometheus.exporters.smartctl.enable = true;`
3. Notice nothing about the NVMe device present in `http://127.0.0.1:9633/metrics`
4. Notice errors in `journalctl -u prometheus-smartctl-exporter.service`

### Expected behavior
I would expect the NVMe device to have its smart data collected. I don't have an opinion on whether they should be collected from the top-level device (e.g. `/dev/nvme0`) or at the namespace level (e.g. `/dev/nvme0n1`).

### Additional context

smartctl_exporter gets started as a user that doesn't have read access to top-level nvme devices, which causes it to completely ignore them (i.e. behave as if they didn't exist; see [#91 on smartctl_exporter](https://github.com/prometheus-community/smartctl_exporter/issues/91#issuecomment-1377214270_) for the bug about it being silent). It does have access to devices at namespace level, but its device auto-detection detects the top-level one.

It seems that smartctl claims that the "correct" level to query is `/dev/nvme0` (see `smartctl --scan`, even when `smartctl -a /dev/nvme0n1` also works.

The reason the exporter can query all the other devices is because it runs with `disk` in supplementary groups:

```
# systemctl cat prometheus-smartctl-exporter.service 
(...)
[Service]
(...)
SupplementaryGroups=disk
```

As shown above, top-level NVMe devices are owned by `root:root`. I guess this might be caused by them being char (as opposed to block) devices.

### Notify maintainers
@mweinelt @Frostman 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 23.05 (Stoat), 23.05.git.d8b095dabd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(robryk): `""`
 - nixpkgs: `/etc/nixpkgs`
 ```

My nixpkgs version is c4e1db0e2571a5f134471e6aa7b7fce129c7d822 with own patches on top.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210041
