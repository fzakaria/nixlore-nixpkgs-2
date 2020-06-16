From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redis warns about transparent huge pages support in kernel
Date: Tue, 16 Jun 2020 11:55:19 +0000
Message-ID: <90602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90602
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Install redis via:
```
services.redis.enable = true;
services.redis.vmOverCommit = true;
```
2. Look at the `redis` log `journalctl -u redis.service` and observe:
> WARNING you have Transparent Huge Pages (THP) support enabled in your kernel. This will create latency and memory usage issues with Redis. To fix this issue run the command 'echo never > /sys/kernel/mm/transparent_hugepage/enabled' as root, and add it to your /etc/rc.local in order to retain the setting after a reboot. Redis must be restarted after THP is disabled.
3. reboot

**Expected behavior**
No warnings or errors in `redis` log.

**Additional context**
I thought [this](https://github.com/NixOS/nixpkgs/blob/a84b797b28eb104db758b5cb2b61ba8face6744b/nixos/modules/services/databases/redis.nix#L196) line was supposed to prevent such a warning... :thinking:

**Notify maintainers**

ping @peti @flokli @Mic92 @maralorn

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1589.9137f05564e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1589.9137f05564e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: redis
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90602
