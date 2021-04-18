From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Screen sharing in Firefox with Wayland Gnome
Date: Sun, 18 Apr 2021 16:21:08 +0000
Message-ID: <119810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119810
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

A couple of days ago screen sharing stopped working. I primarily use it with JitSi in Firefox and it used to work just fine.

**To Reproduce**
Steps to reproduce the behavior:

1. Using Gnome with Wayland start Firefox (from a terminal to see error message below)
2. Navigate to a website with screen sharing, e.g. <https://meet.jit.si/screen-sharing-test>
3. Try sharing the screen

**Expected behavior**
After selecting the screen it will be shared with the web application.

**Screenshots**
https://user-images.githubusercontent.com/1684495/115152378-222c2880-a071-11eb-9fae-7d2664a69c0c.mp4

**Additional context**

The `firefox-wayland` package is installed using Home Manager from `nixpkgs`. Current (affected) version is 87.0.

In the terminal where I ran Firefox I see an error:
```
[E][000000378.275192][context.c:224 pw_context_new()] context 0x7fb26b509400: can't load config client.conf: No such file or directory 
```
It works if I downgrade to Firefox 85.0.1, for example like this:
```
$ nix-shell \
  -p firefox-wayland \
  -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/bed08131cd29a85f19716d9351940bdc34834492.tar.gz
...
[nix-shell:~]$ firefox --version
Mozilla Firefox 85.0.1

[nix-shell:~]$ firefox
...
```
**Notify maintainers**
@edolstra
@lovesegfault
@mweinelt

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 20.09.3793.cce26cd83d2 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210317_8a5203d`
 - channels(root): `"nixos-20.09.3824.dec334fa196"`
 - channels(tad): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/tad/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119810
