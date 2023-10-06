From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prometheus-alertmanager: files owned by alertmanager:alertmanager are reset to root:root
Date: Fri, 06 Oct 2023 19:16:57 +0000
Message-ID: <259435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259435
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Files configured to be owned by the alertmanager user sometimes get their owner reset to root after `nixos-rebuild switch` or `reboot`.

Unfortunately this does not seem to be systematic, _except_ (in my tests) when first enabling the alertmanager service.

### Steps To Reproduce
Steps to reproduce the behavior:
1. With alertmanager enabled, create a file owned by the user alertmanager:

```nix
services.prometheus.alertmanager = {
  enable = true;
  configuration = { receivers = [{ name = "x"; }]; route.receiver = "x"; };
};
environment.etc."alertmanager.test" = {
  user = "alertmanager"; group = "alertmanager"; mode = "0400"; text = "x";
};
```

2. `nixos-rebuild switch`
3. check `ls -l /etc/alertmanager.test`

### Expected behavior
```
$ ls -l /etc/alertmanager.test
-r-------- 1 alertmanager alertmanager 1 Oct  6 19:03 /etc/alertmanager.test
```
instead of
```
$ ls -l /etc/alertmanager.test
-r-------- 1 root root 1 Oct  6 19:03 /etc/alertmanager.test
```
### Notify maintainers

@benley @fpletz @globin @Frostman


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.20231006.fea7f3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259435
