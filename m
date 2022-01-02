From: "DominikFaust" <DominikFaust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update HAProxy to 2.5.0
Date: Sun, 02 Jan 2022 21:11:59 +0000
Message-ID: <153262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153262
X-GitHub-Login: DominikFaust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: legacyPackages.x86_64-linux.haproxy

current version: 2.3.14
desired version: 2.5.0

**Note: In the newer version of HAProxy the flag for building the Prometheus exporter has changed.**
```patch
     "USE_SYSTEMD=yes"
     "USE_GETADDRINFO=1"
   ] ++ lib.optionals withPrometheusExporter [
-    "EXTRA_OBJS=contrib/prometheus-exporter/service-prometheus.o"
+    "USE_PROMEX=yes"
   ] ++ [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
   enableParallelBuilding = true;

```
This is one of the reasons why the update bot fails to build version 2.5.0 https://r.ryantm.com/log/repology/haproxy/2021-12-31.log.

###### Notify maintainers

maintainers: Thomas Bach <hacking+nixos@babibo.de>

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153262
