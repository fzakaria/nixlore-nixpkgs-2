From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.tempAddresses = "disabled" and networking.networkmanager
Date: Fri, 24 Sep 2021 10:32:35 +0000
Message-ID: <139306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139306
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting `networking.tempAddresses = "disabled"` I would expect this to be respected even when enabling networkmanager.
But I think the 
```
[connection]
ipv6.ip6-privacy=2
```
in the default networkmanager configuration overrides this

### Steps To Reproduce
Steps to reproduce the behavior:
1. networking.tempAddresses = "disabled";
2. networking.networkmanager.enable = "true";
3. check ip

### Expected behavior
respect global setting

### Additional context
manually adding 
```
[connection]
ipv6.ip6-privacy=0
```
to networking.networkmanager.extraConfig works
### Notify maintainers


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: networking.networkmanager.enable networking.tempAddresses
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139306
