From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox 82 and firefox-bin 82 do not run under Wayland when LTO is enabled
Date: Thu, 22 Oct 2020 23:31:00 +0000
Message-ID: <101429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101429
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
When I attempt to run firefox-wayland within my Sway session it runs under X11. This happens even if I set `XDG_SESSION_TYPE=wayland` and `MOZ_ENABLE_WAYLAND=1`. If I set `GDK_BACKEND=wayland` then Firefox prints to stderr:
```
(firefox:4408): Gtk-WARNING **: 23:20:43.048: cannot open display: :0
mozilla::detail::MutexImpl::~MutexImpl: pthread_mutex_destroy failed: Device or resource busy
```
and then crashes with a segfault. I get the same result with firefox-bin

**To Reproduce**
Steps to reproduce the behavior:
1.`nix-shell -p firefox-wayland --run "env GDK_BACKEND=wayland firefox"`

**Expected behavior**
A clear and concise description of what you expected to happen.
Firefox runs using Wayland

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@edolstra @andir

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.14, NixOS, 21.03.git.a920bf43082 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre246543.24c9b05ac53"`
 - channels(artemis): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [firefox,firefox-bin,firefox-wayland]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101429
