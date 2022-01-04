From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radicale 3.1.0 fails to build on ZFS
Date: Tue, 04 Jan 2022 13:14:55 +0000
Message-ID: <153473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153473
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since a06f2818 `radicale` won't build (http://ix.io/3KyI)

From the above logs:
```
~/src/github.com/nixpkgs @a06f2818 ❯ nix-build . -A radicale --no-out-link --arg substitute false
this derivation will be built:
  /nix/store/f2k7649gnqp4js7k4f4xrdi5xgwbm58q-radicale-3.1.0.drv
building '/nix/store/f2k7649gnqp4js7k4f4xrdi5xgwbm58q-radicale-3.1.0.drv'...
....
```
```
~/src/github.com/nixpkgs @a06f2818 ❯ nix show-derivation /nix/store/f2k7649gnqp4js7k4f4xrdi5xgwbm58q-radicale-3.1.0.drv
{
  "/nix/store/f2k7649gnqp4js7k4f4xrdi5xgwbm58q-radicale-3.1.0.drv": {
    "outputs": {
      "out": {
        "path": "/nix/store/2w33b2dxqi3gr8jhi27dacasny3fqrn3-radicale-3.1.0"
      }
    },
   ...
}
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `git checkout a06f2818`
2. `nix-build -A radicale --no-out-link --arg substitute false`

### Notify maintainers

@dotlambda

### Metadata
```
~/src/github.com/nixpkgs @a06f2818 ❯ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                       14:09:50
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.21, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/store/4hzi9dcwk5cmcy5xg7wxjbkhh2v1igbi-qmj9pamnl7pvxi492sycwci3bjfkgpis-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153473
