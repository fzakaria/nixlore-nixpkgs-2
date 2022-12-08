From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.1
Date: Thu, 08 Dec 2022 18:55:56 +0000
Message-ID: <205123.c1343188806@nixpkgs.nixlore.dev>
In-Reply-To: <205123@nixpkgs.nixlore.dev>
References: <205123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205123#issuecomment-1343188806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh. Now it stopped working for me again and I don't get why.

```nix
  services.prometheus.exporters.smartctl = {
    enable = true;
    devices = [
      "/dev/nvme0n1"
      "/dev/nvme1n1"
    ];
  };
```

```
ExecStart=/nix/store/2z8xfw2kz732kmz8halkmc8fgln3h93s-smartctl_exporter-0.9.1/bin/smartctl_exporter --web.listen-address="0.0.0.0:9633" --smartctl.path="/nix/store/d0v92myqqng697x4r6fdsvf6rcq930xz-smartmontools-7.3/bin/smartctl" --smartctl.interval="60s" --smartctl.device=/dev/nvme0n1 --smartctl.device=/dev/nvme1n1
```

```
❯ ls -la /dev/nvme?n?
brw-rw---- 1 root disk 259, 0  6. Dez 23:05 /dev/nvme0n1
brw-rw---- 1 root disk 259, 2  6. Dez 20:53 /dev/nvme1n1
```

```
Dez 08 19:53:20 gaia systemd[1]: Started prometheus-smartctl-exporter.service.
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.948Z caller=main.go:90 level=info msg="Starting smartctl_exporter" version="(version=0.9.1, branch=, revision=)"
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.948Z caller=main.go:91 level=info msg="Build context" build_context="(go=go1.19.3, user=, date=)"
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.958Z caller=main.go:112 level=warn msg="Device unavailable" name=/dev/nvme0n1
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.958Z caller=main.go:112 level=warn msg="Device unavailable" name=/dev/nvme1n1
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.958Z caller=main.go:119 level=info msg="No devices specified, trying to load them automatically"
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.967Z caller=readjson.go:69 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.967Z caller=readjson.go:123 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.967Z caller=readjson.go:155 level=error msg="Smartctl open device: /dev/nvme0 failed: Permission denied"
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.977Z caller=readjson.go:69 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.977Z caller=readjson.go:123 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.977Z caller=readjson.go:155 level=error msg="Smartctl open device: /dev/nvme1 failed: Permission denied"
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.977Z caller=tls_config.go:232 level=info msg="Listening on" address=[::]:9633
Dez 08 19:53:20 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:20.977Z caller=tls_config.go:235 level=info msg="TLS is disabled." http2=false address=[::]:9633
Dez 08 19:53:26 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:26.776Z caller=readjson.go:69 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
Dez 08 19:53:26 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:26.776Z caller=readjson.go:123 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
Dez 08 19:53:26 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:26.776Z caller=readjson.go:155 level=error msg="Smartctl open device: /dev/nvme0 failed: Permission denied"
Dez 08 19:53:26 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:26.793Z caller=readjson.go:69 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
Dez 08 19:53:26 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:26.793Z caller=readjson.go:123 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
Dez 08 19:53:26 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:26.793Z caller=readjson.go:155 level=error msg="Smartctl open device: /dev/nvme1 failed: Permission denied"
Dez 08 19:53:31 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:31.034Z caller=readjson.go:69 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
Dez 08 19:53:31 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:31.034Z caller=readjson.go:123 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
Dez 08 19:53:31 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:31.034Z caller=readjson.go:155 level=error msg="Smartctl open device: /dev/nvme0 failed: Permission denied"
Dez 08 19:53:31 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:31.044Z caller=readjson.go:69 level=warn msg="S.M.A.R.T. output reading" err="exit status 2"
Dez 08 19:53:31 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:31.044Z caller=readjson.go:123 level=error msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode"
Dez 08 19:53:31 gaia smartctl_exporter[2336395]: ts=2022-12-08T18:53:31.044Z caller=readjson.go:155 level=error msg="Smartctl open device: /dev/nvme1 failed: Permission denied"
