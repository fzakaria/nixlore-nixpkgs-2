From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd confinement does not work well with UMask=0077 + non-root user
Date: Sat, 27 Nov 2021 14:22:51 +0000
Message-ID: <147599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147599
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upgrading another system, I've run into troubles with a couple of services that had gained `ServiceConfig.UMask="0077"`

### Steps To Reproduce
Steps to reproduce the behavior:
1. This service won't start:
```
    users.users.test.isSystemUser = true;
    users.users.test.group = "test";
    users.groups.test = {};
    systemd.services.test = {
      description = "test service";
      serviceConfig = {
        Type = "simple";
        User = "test";
        ExecStart = "${pkgs.coreutils}/bin/true";
        UMask = "0077";
      };
      confinement = {
        enable = true;
        binSh = null;
        mode = "chroot-only";
      };
    };
```
2. Logs
```
machine # [    8.816255] systemd[1]: Started test service.
machine # [    8.831186] systemd[873]: Failed to create directory at /var/empty/usr: Operation not permitted
machine # [    8.862977] systemd[1]: test.service: Main process exited, code=exited, status=203/EXEC
machine # [    8.867564] systemd[1]: test.service: Failed with result 'exit-code'.
```
3. I debugged this with bind-mounting a static binary directly in / that accepted to run and sleep peacefully to inspect the chroot, it turns out /nix and /nix/store are root:root and 0700 e.g. the UMask directly impacts directories implicitly needed for bind mounting. Since /nix is non-traversable, systemd can't run the ExecStart command. That took me a while to figure...

### Expected behavior
Either we can figure a way for UMask to not affect these paths, or somehow make these paths to be owned by the test user (but we'd have to figure what paths to chown...), or we should add an assertion that UMask is not &0001(o=x) in the confinement module

### Notify maintainers
@aszlig @flokli 

### Metadata
Running nixos-unstable with nixpkgs 39cb89ef2ffcbef8d2ac2d52267ac69121a6becb if that matters (confinement didn't change in ages, but systemd version might have changed something -- although in my case the 0077 umasks were added to services on nixpkgs side so I'm not sure)


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147599
