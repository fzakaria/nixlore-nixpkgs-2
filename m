From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geoipupdate.conf derivation is rebuilt every system deployment even when unchanged
Date: Sat, 19 Mar 2022 19:18:45 +0000
Message-ID: <164886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164886
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Having the [geoipupdate](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/geoipupdate.nix) module enabled causes a derivation build every system rebuild even when nothing changes

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure the `geoipupdate` module for your system using the following configuration:
```nix
    geoipupdate = {
      enable = true;
      settings = {
        AccountID = 123456;
        LicenseKey = builtins.toString ../secrets/maxmind/license_key.txt;
        EditionIDs = [
          "GeoLite2-City"
          "GeoLite2-Country"
          "GeoLite2-ASN"
          "GeoIP2-City"
        ];
        PreserveFileTimes = 0;
      };
    };
```
3. Do a couple system rebuilds consecutively without changing anything:
```
$ # First system deployment using nixops
these 7 derivations will be built:
  /nix/store/w27sn76f33k8waixw3hnlipmava9jij5-geoipupdate.conf.drv
  /nix/store/x2vydck3hqi2skgg8awrsm034f4dhm9v-start-pre-full-privileges.drv
  /nix/store/4shzh831jnhzp1xdgsn2drin7xgwmlfv-unit-geoipupdate.service.drv
  /nix/store/qjdi15iml0h9n0ghn9r5xcjrppdxjh94-system-units.drv
  /nix/store/w8la07zj788isrb33mx0vp25r97q51fl-etc.drv
  /nix/store/c0fa5s63hj1vmr9jkyfkcpk58vic1zv8-nixos-system-me-21.11.20220304.47cd670.drv
  /nix/store/pq6x2nabfhp23p5c7ak1milc38537y79-nixops-machines.drv
building '/nix/store/w27sn76f33k8waixw3hnlipmava9jij5-geoipupdate.conf.drv'...
building '/nix/store/x2vydck3hqi2skgg8awrsm034f4dhm9v-start-pre-full-privileges.drv'...
building '/nix/store/4shzh831jnhzp1xdgsn2drin7xgwmlfv-unit-geoipupdate.service.drv'...
building '/nix/store/qjdi15iml0h9n0ghn9r5xcjrppdxjh94-system-units.drv'...
building '/nix/store/w8la07zj788isrb33mx0vp25r97q51fl-etc.drv'...
building '/nix/store/c0fa5s63hj1vmr9jkyfkcpk58vic1zv8-nixos-system-me-21.11.20220304.47cd670.drv'...
building '/nix/store/pq6x2nabfhp23p5c7ak1milc38537y79-nixops-machines.drv'...
$ # Second system deployment using nixops
these 7 derivations will be built:
  /nix/store/m2q1sg06k24wf40f8zdi4isniwbr7yzd-geoipupdate.conf.drv
  /nix/store/7f0q1903jnwrxn8a36mmdkx5p3khi97v-start-pre-full-privileges.drv
  /nix/store/70q0arb4n51q30ivwks5ki6ic89yirky-unit-geoipupdate.service.drv
  /nix/store/b4ixn6qkcxylgpqih5fx03dajrzyy7sa-system-units.drv
  /nix/store/828z5pcvn2277vqp2h9593v14lkck916-etc.drv
  /nix/store/q387k99w70jnd58dbd4akhnjdy4grb09-nixos-system-me-21.11.20220304.47cd670.drv
  /nix/store/xbd2n8h4x4pr8xs34ndcbn7dwsq8jj13-nixops-machines.drv
building '/nix/store/m2q1sg06k24wf40f8zdi4isniwbr7yzd-geoipupdate.conf.drv'...
building '/nix/store/7f0q1903jnwrxn8a36mmdkx5p3khi97v-start-pre-full-privileges.drv'...
building '/nix/store/70q0arb4n51q30ivwks5ki6ic89yirky-unit-geoipupdate.service.drv'...
building '/nix/store/b4ixn6qkcxylgpqih5fx03dajrzyy7sa-system-units.drv'...
building '/nix/store/828z5pcvn2277vqp2h9593v14lkck916-etc.drv'...
building '/nix/store/q387k99w70jnd58dbd4akhnjdy4grb09-nixos-system-me-21.11.20220304.47cd670.drv'...
building '/nix/store/xbd2n8h4x4pr8xs34ndcbn7dwsq8jj13-nixops-machines.drv'...
```

### Expected behavior
No-op system rebuilds where no configuration changes are made should not cause the `geoipupdate.conf` derivation to be rebuilt

### Notify maintainers
@talyz

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.11, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220318_8ad485e`
 - channels(root): `"nixos-21.05.3948.d14d83a3691, home-manager-21.05, nixos-unstable-21.11pre320334.82155ff501c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164886
