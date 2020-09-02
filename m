From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Octave 5.2.0: error finding Qt platform plugin on Darwin
Date: Wed, 02 Sep 2020 23:12:27 +0000
Message-ID: <96984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96984
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running Octave on Darwin I observed the following error:
```
qt.qpa.plugin: Could not find the Qt platform plugin "cocoa" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
**To Reproduce**
Steps to reproduce the behavior:
1. Build `octaveFull` on Darwin (required #96979 and #96982 on top of nixpkgs master for me)
2. Octave will abort.  Run octave with `OCTAVE_SHOW_GUI_MESSAGES=1` (took me ages to find this!) and you should see the error message above.

**Expected behavior**
Octave should pick up the plugin.

I found I could work around the issue by setting `QT_PA_PLATFORM_PLUGIN_PATH=/nix/store/...-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms`, so one potential fix would be to wrap octave to set this.  I'll make a PR for that.

**Notify maintainers**

@idontgetoutmuch @doronbehar

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS `
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(...): `"nixpkgs-20.09pre239985.a332da8588a"`
 - nixpkgs: `/Users/.../.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96984
