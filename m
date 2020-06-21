From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strange prometheus assertion about "the alertmanagerURL option has been removed"
Date: Sun, 21 Jun 2020 16:41:20 +0000
Message-ID: <91240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91240
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
Failed assertions:
- The option definition `services.prometheus.alertmanagerURL' in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/monitoring/prometheus/default.nix' no longer has any effect; please remove it.
Due to incompatibility, the alertmanagerURL option has been removed,
please use 'services.prometheus2.alertmanagers' instead.
```

I get the above error (which seems to be defined here: https://github.com/NixOS/nixpkgs/blob/838822a2e52d8b217711b7e573c5e347139f02e7/nixos/modules/services/monitoring/prometheus/alertmanager.nix#L36), so I assumed oh no the promotheus service I defined is now deprecated... However if i change it over to `prometheus2` I then get an notice of:

```
trace: warning: The option `services.prometheus2' defined in `/etc/nixos/services-XenonKiloCranberry.nix' has been renamed to `services.prometheus'.
```

So possibly the first assertion is now incorrect?

(use '--show-trace' to show detailed location information)

**To Reproduce (the initial case)**
```
  services.prometheus = {
    enable = true;
    alertmanagerURL = [ "http://localhost:9093" ];
  };
```


**Expected behavior**
Not return a misleading notice.


**Metadata**

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.105, NixOS, 20.03.2133.8946799e079 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2133.8946799e079, unstable-20.09pre228453.dcb64ea42e6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91240
