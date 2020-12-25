From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma on wayland apps doesn't work properly
Date: Fri, 25 Dec 2020 20:44:03 +0000
Message-ID: <107595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107595
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

- plasmashell tasklist widget doesn't show anything
- yakuake can't position itself correctly
- spectacle can't take screenshots
- some others apps (which takes screenshots, injects input, looks at active window list) are broken too

**To Reproduce**
Steps to reproduce the behavior:
1. Run nixos on master with those patches applied: #107472 #107476 (required for startplasma-wayland to work)
2. Start plasma with
```bash
export QT_LOGGING_RULES="kwin_*.debug=true" # For logging, doesn't required for reproduction
dbus-run-session startplasma-wayland
```
3. See some apps doesn't work correctly

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

There are error lines in logs:
```
KWIN_UTILS: Could not find the desktop file for "/nix/store/v24qakxc15pnj60i7ydqzsd9svdjdjp6-plasma-workspace-5.20.4/bin/.plasmashell-wrapped"
KWIN_UTILS: Could not find the desktop file for "/nix/store/0kbrkb257806lgx5q46gw59scgd2vhqm-yakuake/bin/.yakuake-wrapped"
KWIN_UTILS: Could not find the desktop file for "/nix/store/rabb2qzn14fvq4ksvd063fwcj6d9hwq8-spectacle/bin/.spectacle-wrapped"
```
But spectacle and yakuake DO have .desktop files, probally it can't be found because of wrappers?

.desktop files are required, because kwin enforces security by using them, i.e for seeing active windows
```
X-KDE-Wayland-Interfaces=org_kde_plasma_window_management
```
should be present in .desktop file

**Notify maintainers**

@worldofpeace @ttuegel

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - plasma5.plasma-workspace 
  - yakuake
  - spectacle
  - kdeFrameworks.krunner
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107595
