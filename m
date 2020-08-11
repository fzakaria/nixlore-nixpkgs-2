From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: microsoft teams shows black window with red border
Date: Tue, 11 Aug 2020 17:56:05 +0000
Message-ID: <95202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95202
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to screenshare in exwm with teams 1.3.00.16851 you'll just get a red border and black screen under kde/exwm.

Workaround: screenshare in kde before starting exwm

possibly related #87069

I guess that means within exwm the screenshare window isn't composited? not sure.

The recommended workaround on teams is to rename `rect-overlay` so it won't be used, but I'm not sure it would have helped here. If it does fix the issue, maybe the nix package should do that renaming workaround. See the accepted answer [in this microsoft teams bug](https://docs.microsoft.com/en-us/answers/questions/42095/sharing-screen-not-working-anymore-bug.html).

**To Reproduce**
Steps to reproduce the behavior:
1. be in kde and start emacs, replace window manager with exwm
2. call someone and screenshare on teams
3. see black screen with red border

**Expected behavior**

What was a black screen is now transparent and screen sharing works as expected.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.2, NixOS, 20.09pre229574.0a146054bdf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre229574.0a146054bdf"`
 - channels(cody): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95202
