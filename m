From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.1
Date: Thu, 08 Dec 2022 19:19:14 +0000
Message-ID: <205123.c1343232324@nixpkgs.nixlore.dev>
In-Reply-To: <205123@nixpkgs.nixlore.dev>
References: <205123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205123#issuecomment-1343232324
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting, works fine for me using `systemd-run` (b/c I don't know how to safely apply it to my system which is running stable).

```
 ➜  ls -la /dev/nvme?n?
brw-rw---- 1 root disk 259, 0 Dec  8 00:04 /dev/nvme0n1
brw-rw---- 1 root disk 259, 5 Dec  8 00:04 /dev/nvme1n1
brw-rw---- 1 root disk 259, 8 Dec  8 00:04 /dev/nvme2n1
brw-rw---- 1 root disk 259, 4 Dec  8 00:04 /dev/nvme3n1
brw-rw---- 1 root disk 259, 9 Dec  8 00:04 /dev/nvme4n1
```

no errors

```
$ systemd-run -p DynamicUser=true -p SupplementaryGroups=disk -p AmbientCapabilities=CAP_SYS_ADMIN -t /nix/store/dr0xh5gk5j91p9f9hkysycmym0lbyn6y-smartctl_exporter-0.9.1/bin/smartctl_exporter --web.listen-address=127.0.0.1:9633 --smartctl.path=/nix/store/ynskqlb13y7ixk00zdjzsy1yv36db69n-smartmontools-7.3/bin/smartctl
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to manage system services or other units.
Authenticating as: frostman
Password:
==== AUTHENTICATION COMPLETE ====
Running as unit: run-u1492.service
Press ^] three times within 1s to disconnect TTY.
ts=2022-12-08T19:13:29.390Z caller=main.go:90 level=info msg="Starting smartctl_exporter" version="(version=0.9.1, branch=, revision=)"
ts=2022-12-08T19:13:29.390Z caller=main.go:91 level=info msg="Build context" build_context="(go=go1.19.3, user=, date=)"
ts=2022-12-08T19:13:29.406Z caller=main.go:119 level=info msg="No devices specified, trying to load them automatically"
ts=2022-12-08T19:13:29.697Z caller=tls_config.go:232 level=info msg="Listening on" address=127.0.0.1:9633
ts=2022-12-08T19:13:29.697Z caller=tls_config.go:235 level=info msg="TLS is disabled." http2=false address=127.0.0.1:9633
```

```
 ➜  curl http://127.0.0.1:9633/metrics
...
# HELP smartctl_device_status Device status
# TYPE smartctl_device_status gauge
smartctl_device_status{device="nvme0"} 1
smartctl_device_status{device="nvme1"} 1
smartctl_device_status{device="nvme2"} 1
smartctl_device_status{device="nvme3"} 1
smartctl_device_status{device="nvme4"} 1
...
```

and the similar if running with `--smartctl.device=/dev/nvme0 --smartctl.device=/dev/nvme1`:

```
 ➜  curl http://127.0.0.1:9633/metrics
...
# HELP smartctl_device_smart_status General smart status
# TYPE smartctl_device_smart_status gauge
smartctl_device_smart_status{device="nvme0"} 1
smartctl_device_smart_status{device="nvme1"} 1
...
```
