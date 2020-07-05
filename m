From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: workrave fails to commit changes to dconf
Date: Sun, 05 Jul 2020 09:10:10 +0000
Message-ID: <92319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92319
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm not able to modify the settings of workrave. I'm seeing the following error on the command line:
```
(workrave:3920): dconf-WARNING **: 12:01:18.760: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```
These errors are repeated many many times. At least whenever I try to modify some setting.

**To Reproduce**
Steps to reproduce the behavior:
1. Install: `nix-build '<nixpkgs>' -A workrave`
2. Run: `result/bin/workrave`
3. Right-click the tray icon and choose Preferences. Modify some setting (for instance, uncheck "Enable timer". The box gets automatically checked immediately again. Similarly, if I change some other settings, the values just quickly switch back to the defaults.

Probably this is related to the fact that I'm not running GNOME nor any of its services on my desktop environment. But shouldn't workrave be wrapped so that it worked and had all its dependencies included somehow?

**Expected behavior**

Modifying the settings would persist and take effect.

**Notify maintainers**

cc: @prikhi

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.41, NixOS, 20.09.git.8e75db3f006M (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/etc/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: workrave
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92319
