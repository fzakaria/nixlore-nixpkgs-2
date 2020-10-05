From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon Desktop Environment: Gala crashes when logging in when using a device with a touchscreen
Date: Mon, 05 Oct 2020 23:21:51 +0000
Message-ID: <99674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99674
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I believe that the version of Mutter that Gala relies on does not include a patch that changes how the touchscreen display information is retrieved, resulting in an error like this: `GLib-GIO-ERROR **: 23:00:24.681: Settings schema 'org.gnome.desktop.peripherals.touchscreen' does not contain a key named 'display'`

I've experienced this myself on my Thinkpad T490 that has a touchscreen and found people from the Gentoo and RedHat/Fedora communities experiencing similar issues [here](https://forums.gentoo.org/viewtopic-t-1101478-start-0.html) and [here](https://bugzilla.redhat.com/show_bug.cgi?id=1700337).

**To Reproduce**
Steps to reproduce the behavior:
1. Own a laptop with a touchscreen (in my case, a T490)
2. Set it up with NixOS and the Pantheon Desktop Environment
3. Log into a desktop session with either a regular user or root.

**Expected behavior**
Gala not to crash

**Screenshots**
N/A

**Additional context**
I'm not sure what context to add since this is my first installation of NixOS on actual hardware.

**Notify maintainers**
@worldofpeace 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.68, NixOS, 20.03.3087.b4db68ff563 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:

Affected packages (that I know of)
```yaml
- pantheon
- gala
- mutter
```

I realize this is hardware specific and you might not have access to anything with a touchscreen to verify any fixes are working, so I'm happy to do what I can to help out here. Feel free to contact me directly if that's something that would be helpful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99674
