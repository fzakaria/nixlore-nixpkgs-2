From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LXQT polkit rules for backlight keys don't work
Date: Sun, 18 Apr 2021 02:34:26 +0000
Message-ID: <119766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119766
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Keyboard backlight keys don't work out of the box on LXQT.  Pressing one brings up a polkit dialog for authorization to run `/run/current-system/sw/bin/lxqt-backlight_backend` as superuser.  Of course, changing the backlight brightness should not require authorization.

liblxqt provides an `lxqt_backlight_backend_get_write_stream()` function in `lxqtbacklight/linux_backend/driver/libbacklight_backend.c` which I believe is the problematic code path.  This function calls a `lxqt-backlight_backend` helper utility as follows:

    FILE *lxqt_backlight_backend_get_write_stream()
    {
        FILE *stream = popen("pkexec lxqt-backlight_backend --stdin", "w");
        return stream;
    }

There is a polkit rule for this:

    $ cat liblxqt/polkit/org.lxqt.backlight.pkexec.policy.in
    <?xml version="1.0" encoding="UTF-8"?> <!DOCTYPE policyconfig PUBLIC
     "-//freedesktop//DTD PolicyKit Policy Configuration 1.0//EN"
     "http://www.freedesktop.org/standards/PolicyKit/1/policyconfig.dtd">
    <policyconfig>
      <action id="org.lxqt.backlight.pkexec">
        <message>Authentication is required to Change Brightness</message>
        <icon_name>battery</icon_name>
        <defaults>
          <allow_any>no</allow_any>
          <allow_inactive>no</allow_inactive>
          <allow_active>yes</allow_active>
        </defaults>
        <annotate key="org.freedesktop.policykit.exec.path">${CMAKE_INSTALL_PREFIX}/bin/lxqt-backlight_backend</annotate>
      </action>
    </policyconfig>

However, this rule ends up expanding to e.g.:

    <annotate key="org.freedesktop.policykit.exec.path">/nix/store/k1w634ib02dxqh046icm2i7ml28iycq5-liblxqt-0.17.0/bin/lxqt-backlight_backend</annotate>

and polkit is presumably just finding the binary in `/run/current-system/sw/bin`.  It appears that pkexec doesn't resolve symlinks, as if I run `pkexec` on the `/run/current-system` path, I get the prompt, whereas if I run `pkexec` on the resolved path, I don't get prompted, and I can adjust the brightness from the command line.

I'm not sure what the proper solution is here.  I don't know enough about polkit to have an opinion on its symlink handling.  Maybe we can provide another polkit rule for the `/run/current-system` path?

**To Reproduce**
Steps to reproduce the behavior:
1. Install LXQT and boot into it.
2. Press a display brightness key on your keyboard.
3. See polkit dialog appear.

**Expected behavior**
Display brightness should be adjustable without entering your password.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
I'm running NixOS 20.09, and have hit this bug both with the shipped LXQT, as well as when I backported 0.17.0 from #119577.

**Notify maintainers**
Hi there @romildo, thanks for providing an update to 0.17 so quickly!

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.111, NixOS, 20.09.git.72e016cf03f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-unstable-21.05pre272788.870dbb751f4"`
 - channels(khumba): `""`
 - nixpkgs: `/git/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119766
