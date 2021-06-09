From: "pnelson" <pnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: auto-cpufreq: should start on boot if enabled
Date: Wed, 09 Jun 2021 07:14:15 +0000
Message-ID: <126320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126320
X-GitHub-Login: pnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I believe the auto-cpufreq daemon should start on boot if enabled.

**To Reproduce**
1. Enable auto-cpufreq daemon: `services.auto-cpufreq.enable = true;`.
2. Reboot the system.
3. Run `systemctl status auto-cpufreq`.
4. Observe auto-cpufreq as dead/inactive.

**Expected behavior**
auto-cpufreq service should be started on boot.

**Additional context**
I was using the unstable service in 20.09 and it worked as expected. In 21.05 stable, the service starts dead/inactive and my system is very slow. I manually start the service and I'm back to the NixOS I know and love.

I was able to fix this by adding the following to my configuration:
```
  systemd.services.auto-cpufreq.wantedBy = [ "default.target" ];
```

**Notify maintainers**
@Technical27 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.05.804.5de44c15758 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(pnelson): `""`
 - channels(root): `"nixos-21.05.804.5de44c15758, nixos-unstable-21.11pre294109.fbfb79400a0, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126320
