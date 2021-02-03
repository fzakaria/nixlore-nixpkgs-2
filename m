From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nearly all services assume coreutils is present / systemd-confinement doesn't
Date: Wed, 03 Feb 2021 09:48:47 +0000
Message-ID: <111723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111723
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I just tried to enable confinement for a service, and it broke because it had a bare `ln` line in `ExecStartPre`. `systemd-confinement` only looks at the closure of the `Exec` lines and does not include the service's path.

This could be solved in two ways, either `systemd-confinement` also takes the service's `Path` into account, or services are more explicit about relying on `coreutils`. When I had a look in the repo, I found a grand total of two services that call `${pkgs.coreutils}/bin/ln` rather than just `ln`, and this is probably also extended to more binaries. However, `confinement.fullUnit` specifically exists so the default does not pull in `coreutils`.

**To Reproduce**
Steps to reproduce the behavior:
1. Pick any service that relies on `coreutils` being in the path, I started with Grafana
2. Enable hardening for it:
```
systemd.services.grafana = {
  confinement.enable = true;
  serviceConfig.BindPaths = ["/var/lib/grafana"];
};
```
3. Activate and discover Grafana will no longer start:
```
grafana-pre-start[6753]: /nix/store/65y806k0bs348cadw040qzga6jcd433c-unit-script-grafana-pre-start/bin/grafana-pre-start: line 2: ln: command not found
```
4. Add coreutils:
```
systemd.services.grafana = {
  confinement = {
    enable = true;
    packages = [ pkgs.coreutils ];
  };
  serviceConfig.BindPaths = ["/var/lib/grafana"];
};
```
5. See Grafana start fine

**Expected behavior**
Service starts without needing to add `coreutils`.

**Additional context**
I realise that `coreutils` has been a part of the default path for services for quite a long time and services are written with this in mind. I realise that actually changing this list is unlikely to happen, especially in the short term. I would however like to ask whether services should be written with this list in mind, or whether they should be explicit in their dependencies.

https://github.com/NixOS/nixpkgs/blob/df18d77f1ea455909d0799edfa2e425aa04faf14/nixos/modules/system/boot/systemd.nix#L255-L262

I guess my question boils down to this: Should users wanting to enable confinement themselves be expected to look at the unit file and add dependencies from the above list manually, risking breakage if a service is updated to use a listed dependency, should they when in doubt just enable `fullUnit` (contradicting the docs) or should services directly reference packages from this list so they'll be included in the `Exec` closures?

**Notify maintainers**
@aszlig
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111723
