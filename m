From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nut: tries to start upsd and upsdrv in netclient mode (should only start upsmon)
Date: Fri, 10 Jun 2022 07:32:35 +0000
Message-ID: <177139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177139
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `power.ups = { enable = true; mode = "netclient"; }`
2. rebuild switch
3. observe in syslog/systemd that upsd and upsdrv tried to start but failed

### Expected behavior
Only the service `upsmon` is configured, enabled and started when in `netclient` mode.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.05 (Quokka), 22.05.20220606.f05e7d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/c9p9vibs97r2n06gpzvbkg87dl643nm4-source`
```
(Not using channels but a flake, I'm on `22.05`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177139
