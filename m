From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prometheus-rspamd-exporter broken on 22.11 and unstable
Date: Thu, 12 Jan 2023 17:14:51 +0000
Message-ID: <210390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210390
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The config.yml for `json_exporter` produced by [NixOS' prometheus-rspamd-exporter](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/exporters/rspamd.nix) module does not work with `json_exporter` 0.5.0, which is the version shipped by NixOS 22.11 and current unstable.

There was a breaking change in their config format: https://github.com/prometheus-community/json_exporter/pull/166
Now, a top-level `modules` key is needed, and all config files for json_exporter 0.4.0 and prior are broken.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable `services.prometheus.exporters.rspamd` and configure it
2. start the service
3. try to get some metrics from the exporter, e.g. via `curl localhost:7980/probe`

Instead of returning metrics, the exporter answers with a HTTP 400 and `Unknown module "default"`.

### Expected behavior
The exporter should return metrics, as it did on NixOS 22.05 with json_exporter 0.4.0.

### Screenshots
Log output from starting the exporter on 22.05:
```
ts=2023-01-12T16:29:09.721Z caller=main.go:52 level=info msg="Starting json_exporter" version="(version=, branch=, revision=)"
ts=2023-01-12T16:29:09.721Z caller=main.go:53 level=info msg="Build context" build="(go=go1.17.13, user=, date=)"
ts=2023-01-12T16:29:09.721Z caller=main.go:55 level=info msg="Loading config file" file=/nix/store/hll3a1r19z43vfykr6dvfkjxn6hjpiaa-rspamd-exporter-config.yml
ts=2023-01-12T16:29:09.724Z caller=main.go:65 level=info msg="Loaded config file" config="{\"Headers\":null,\"Metrics\":[{\"Name\":\"rspamd_actions_add_header\",\"Path\":\"{ .actions['add\\\\ header'] }\" [... lots more config] }}"
ts=2023-01-12T16:29:09.725Z caller=tls_config.go:195 level=info msg="TLS is disabled." http2=false
```
And on 22.11:
```
ts=2023-01-12T16:54:05.128Z caller=main.go:53 level=info msg="Starting json_exporter" version="(version=, branch=, revision=)"
ts=2023-01-12T16:54:05.128Z caller=main.go:54 level=info msg="Build context" build="(go=go1.19.4, user=, date=)"
ts=2023-01-12T16:54:05.128Z caller=main.go:56 level=info msg="Loading config file" file=/tmp/config.json
ts=2023-01-12T16:54:05.129Z caller=main.go:66 level=info msg="Loaded config file" config="{\"Modules\":null}"
ts=2023-01-12T16:54:05.129Z caller=tls_config.go:195 level=info msg="TLS is disabled." http2=false
```
Note how 0 modules get loaded.

### Additional context

It's possible that other exporters that are based on json_exporter also need fixing.

### Notify maintainers

@willibutz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.78-hardened1, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/store/phahf796d61dbvz1xvj6yfncjmpvq6sn-ha04c37d5m2p0cmb3cgfbp9m9qv2m3gi-nixos-nixpkgs-e9ade2c8240e00a4784fac282a502efff2786bdc`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210390
