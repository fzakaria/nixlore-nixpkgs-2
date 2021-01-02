From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcap 2.27 -> 2.44: breaks security wrapper for cap_dac_override
Date: Sat, 02 Jan 2021 15:14:21 +0000
Message-ID: <108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108228
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After update libcap from `2.27` to `2.44` error working capabilites.
```
2021-01-02 18:10:15: /nix/store/xl0n8dqgrqvcr5ypk5n1apdna2q861lh-wrapped-plugins/libexec/netdata/plugins.d/slabinfo.plugin ERROR : MAIN : PROCFILE: Cannot open file '/proc/slabinfo' (errno 13, Permission denied)
2021-01-02 18:10:15: /nix/store/xl0n8dqgrqvcr5ypk5n1apdna2q861lh-wrapped-plugins/libexec/netdata/plugins.d/slabinfo.plugin ERROR : MAIN : <- Cannot open file '/proc/slabinfo
```
and
```
cat /proc/slabinfo
cat: /proc/slabinfo: Permission denied
```
Netdata configuration:
```
  services.netdata = {
    enable = true;
    config = {
      plugins = {
        "enable running new plugins" = "no";
        "proc" = "yes";
        "diskspace" = "no";
        "cgroups" = "no";
        "tc" = "no";
        "idlejitter" = "no";
        "slabinfo" = "yes";
        "ebpf_process" = "no";
        "charts.d" = "no";
        "nfacct" = "no";
        "fping" = "no";
        "go.d" = "no";
        "ioping" = "no";
        "python.d" = "no";
        "node.d" = "no";
        "perf" = "no";
        "freeipmi" = "no";
        "apps" = "no";
      };
    };
  };
```
Wrappers cat:
```
    security.wrappers.cat = {
      source = "${pkgs.coreutils}/bin/cat";
      capabilities = "cap_dac_override=ep";
    };

```
**Notify maintainers**
cc @Mic92 @flokli @ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108228
