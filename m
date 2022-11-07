From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.0
Date: Mon, 07 Nov 2022 21:46:28 +0000
Message-ID: <199773.c1306243317@nixpkgs.nixlore.dev>
In-Reply-To: <199773@nixpkgs.nixlore.dev>
References: <199773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199773#issuecomment-1306243317
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With my previous config it crashes. It seems to ignore the devices I pass.

```
❯ ls -lah /dev/nvme*n1
brw-rw---- 1 root disk 259, 0 30. Okt 14:05 /dev/nvme0n1
brw-rw---- 1 root disk 259, 2 30. Okt 14:05 /dev/nvme1n1
```

```
ExecStart=/nix/store/w4mf1lfx9x5q8xgwz6mvabrn56pbgn5x-smartctl_exporter-0.9.0/bin/smartctl_exporter --web.listen-address="0.0.0.0:9633" --smartctl.path="/nix/store/picpj8rnjnsdqif9y4zakz9glknamhsw-smartmontools-7.3/bin/smartctl" --smartctl.interval="60s" --smartctl.device=/dev/nvme0n1 --smartctl.device=/dev/nvme1n1
```

```
systemd[1]: Started prometheus-smartctl-exporter.service.
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.146Z caller=main.go:94 level=info msg="Starting smartctl_exporter" version="(version=, branch=, revision=)"
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.146Z caller=main.go:95 level=info msg="Build context" build_context="(go=go1.19.3, user=, date=)"
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.158Z caller=main.go:116 level=warn msg="Device unavailable" name=/dev/nvme0n1
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.158Z caller=main.go:116 level=warn msg="Device unavailable" name=/dev/nvme1n1
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.158Z caller=main.go:123 level=info msg="No devices specified, trying to load them automatically"
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.168Z caller=readjson.go:68 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.168Z caller=readjson.go:118 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.168Z caller=readjson.go:150 level=error msg="Smartctl open device: /dev/nvme0 failed: Permission denied"
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.168Z caller=main.go:57 level=error msg="Error collecting SMART data" err="smartctl returned bad data for device /dev/nvme0"
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.178Z caller=readjson.go:68 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.178Z caller=readjson.go:118 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.178Z caller=readjson.go:150 level=error msg="Smartctl open device: /dev/nvme1 failed: Permission denied"
smartctl_exporter[1809638]: ts=2022-11-07T21:44:56.178Z caller=main.go:57 level=error msg="Error collecting SMART data" err="smartctl returned bad data for device /dev/nvme1"
smartctl_exporter[1809638]: panic: runtime error: index out of range [0] with length 0
smartctl_exporter[1809638]: goroutine 43 [running]:
smartctl_exporter[1809638]: main.(*SMARTctlInfo).mineVersion(0xc0000a9e08)
smartctl_exporter[1809638]:         github.com/prometheus-community/smartctl_exporter/smartctlinfo.go:59 +0xba5
smartctl_exporter[1809638]: main.(*SMARTctlInfo).Collect(...)
smartctl_exporter[1809638]:         github.com/prometheus-community/smartctl_exporter/smartctlinfo.go:48
smartctl_exporter[1809638]: main.SMARTctlManagerCollector.Collect({{0x0, 0x0}, 0x0, {0xc0002087a0, 0x2, 0x2}, {0xa788a0, 0xc00023c300}}, 0xc000254120?)
smartctl_exporter[1809638]:         github.com/prometheus-community/smartctl_exporter/main.go:60 +0xd2
smartctl_exporter[1809638]: github.com/prometheus/client_golang/prometheus.DescribeByCollect.func1()
smartctl_exporter[1809638]:         github.com/prometheus/client_golang@v1.13.0/prometheus/collector.go:90 +0x2b
smartctl_exporter[1809638]: created by github.com/prometheus/client_golang/prometheus.DescribeByCollect
smartctl_exporter[1809638]:         github.com/prometheus/client_golang@v1.13.0/prometheus/collector.go:89 +0x9c
systemd[1]: prometheus-smartctl-exporter.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
