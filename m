From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd_exporter: missing version in _build_info metric
Date: Tue, 19 Sep 2023 14:51:53 +0000
Message-ID: <256135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256135
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Exporters running the output of this package report back to Prometheus:

```
systemd_exporter_build_info{goversion="go1.20.8"} 1
```

However if I download and run the binary provided in the upstream tarball, this is reported instead:

```
systemd_exporter_build_info{branch="HEAD",goversion="go1.18.4",revision="46a98612ae97d0da72d85cef3d52cede8f18c432",version="0.5.0"} 1
```

Looks like this needs the [same ldflags that node_exporter uses](https://github.com/NixOS/nixpkgs/blob/386cd5948a2990b75c3883a04097a606791def2b/pkgs/servers/monitoring/prometheus/node-exporter.nix#L27).

### Notify maintainers

@chkno

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256135
