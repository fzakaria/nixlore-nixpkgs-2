From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi-poller prometheus exporter module no longer functional in NixOS
Date: Wed, 16 Nov 2022 00:54:53 +0000
Message-ID: <201388.c1316107455@nixpkgs.nixlore.dev>
In-Reply-To: <201388@nixpkgs.nixlore.dev>
References: <201388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201388#issuecomment-1316107455
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, new minor of the exporter also segfaults when running the test:

```
unifi_poller # [    6.758446] systemd[1]: Started prometheus-unifi-poller-exporter.service.
unifi_poller # [    6.778981] unpoller[906]: 2022/11/16 00:53:53 [INFO] Loading Configuration File: /nix/store/wz5ihl4zwjww28n5nbiaxbkafxsns7ni-prometheus-unifi-poller-exporter.json
unifi_poller # [    6.781814] unpoller[906]: 2022/11/16 00:53:53 [INFO] UniFi Poller v Starting Up! PID: 906
unifi_poller # [    6.783904] unpoller[906]: 2022/11/16 00:53:53 [ERROR] Controller 1 of 1 Auth or Connection Error, retrying: unifi controller: making request: Get "https://unifi:8443/": dial tcp: lookup unifi: Temporary failure in name resolution
unifi_poller # [    6.785718] unpoller[906]: 2022/11/16 00:53:53 [INFO] Prometheus exported at http://0.0.0.0:9130/ - namespace: unpoller
unifi_poller # [    6.786505] unpoller[906]: 2022/11/16 00:53:53 [INFO] Internal web server disabled!
unifi_poller # [    6.789209] unpoller[906]: panic: runtime error: invalid memory address or nil pointer dereference
unifi_poller # [    6.789873] unpoller[906]: [signal SIGSEGV: segmentation violation code=0x1 addr=0x9 pc=0xb43e44]
unifi_poller # [    6.790416] unpoller[906]: goroutine 12 [running]:
unifi_poller # [    6.790745] unpoller[906]: github.com/unpoller/datadogunifi.(*DatadogUnifi).Run(0x0?, {0xeddae8?, 0xc00005fde0?})
unifi_poller # [    6.791323] unpoller[906]:    github.com/unpoller/datadogunifi@v0.0.0-20221109161507-2c4fbce23b95/datadog.go:194 +0x44
unifi_poller # [    6.792329] unpoller[906]: github.com/unpoller/poller.(*UnifiPoller).runOutputMethods.func1(0x0?)
unifi_poller # [    6.792948] unpoller[906]:    github.com/unpoller/poller@v0.0.0-20210623104748-50161c195d5e/outputs.go:85 +0x31
unifi_poller # [    6.794704] unpoller[906]: created by github.com/unpoller/poller.(*UnifiPoller).runOutputMethods
unifi_poller # [    6.795215] unpoller[906]:    github.com/unpoller/poller@v0.0.0-20210623104748-50161c195d5e/outputs.go:84 +0xd0
unifi_poller # [    6.795877] systemd[1]: prometheus-unifi-poller-exporter.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
unifi_poller # [    6.796580] systemd[1]: prometheus-unifi-poller-exporter.service: Failed with result 'exit-code'.
unifi_poller # [    6.797133] systemd[1]: prometheus-unifi-poller-exporter.service: Consumed 19ms CPU time, received 0B IP traffic, sent 248B IP traffic.
unifi_poller # [    7.151815] systemd[1]: prometheus-unifi-poller-exporter.service: Scheduled restart job, restart counter is at 4.
unifi_poller # [    7.154627] systemd[1]: Stopped prometheus-unifi-poller-exporter.service.
unifi_poller # [    7.157406] systemd[1]: prometheus-unifi-poller-exporter.service: Consumed 19ms CPU time, received 0B IP traffic, sent 248B IP traffic.
```

Going to revert to the old version.
