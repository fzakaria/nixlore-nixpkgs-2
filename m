From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager sets incorrect wmclass
Date: Fri, 10 Dec 2021 19:58:18 +0000
Message-ID: <150120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150120
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
virt-manager sets its wmclass to ".virt-manager-wrapped" as opposed to "virt-manager", meaing GNOME (and possibly other DEs) will not know which icon to use for virt-manager's windows. See screenshots.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be running GNOME
2. Have virt-manager installed through environment.systemPackages
3. Open virt-manager
4. Observe the application window uses the generic/"unknown" icon where this is visible (Dash, alt-tab, top bar, ...).
5. Open Looking Glass with Alt+F2 lg
6. Go to the "Windows" tab and see wmclass is ".virt-manager-wrapped"

### Expected behavior
virt-manager sets its wmclass correctly and GNOME is able to display the application's icon correctly.

### Screenshots
![image](https://user-images.githubusercontent.com/55053574/145632799-0979816f-b96a-4782-a54c-7011ca1f9d40.png)
![image](https://user-images.githubusercontent.com/55053574/145632829-f9a1f50d-4def-46bc-a562-ee98f1b43ccd.png)
![image](https://user-images.githubusercontent.com/55053574/145632854-cb6d2d7e-d037-462c-ba04-ed053dcacc1f.png)

### Additional context
System nixpkgs commit: c71f061c68ba8ce53471b767d5049cbd0f3d8490

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.5.0pre20211206_a5e9b54`
 - channels(root): `""`
 - channels(max): `""`
 - nixpkgs: `/etc/nixos/flake-channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150120
