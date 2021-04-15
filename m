From: "karthikiyengar" <karthikiyengar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .xprofile is being sourced twice
Date: Thu, 15 Apr 2021 05:39:56 +0000
Message-ID: <119513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119513
X-GitHub-Login: karthikiyengar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm not sure exactly what is causing this issue, but it looks like `.xprofile` is being called twice as of recently. I'm on unstable, running sddm and xmonad. I do not have other `.xsession` or `.xinitrc` files. 

**To Reproduce**
To debug the issue, I placed this in my `.xprofile`

```bash
#!/usr/bin/env bash
{
  printf '%(%s)T\n$0=%s\n' -1 "$0"
  ps -f -p "$BASHPID" -p "$PPID"
  pstree -ps "$BASHPID"
} >> /tmp/out.log
```

`/tmp/out.log` follows

```
1618464740
$0=/nix/store/vgfg2cr7cwjak93x4b1wp3w6s9m0cjgv-xsession-wrapper
UID          PID    PPID  C STIME TTY          TIME CMD
root       17173    1111  0 11:02 ?        00:00:00 /nix/store/97gym94qjpzhr53ri06zjwld6gwbsl94-sddm-0.19.0/libexec/sddm-helper --socket /tmp/sddm-autha60e02a9-9a85-4d50-96bc-c51eaed3e794 --id 2 --start /nix/store/r9jajxg8laz7aampmvhx99x3nm3b963y-xsession --user kiyengar
kiyengar   17218   17173  0 11:02 ?        00:00:00 /nix/store/jdi2v7ir1sr6vp7pc5x0nhb6lpcmg6xg-bash-4.4-p23/bin/bash /nix/store/vgfg2cr7cwjak93x4b1wp3w6s9m0cjgv-xsession-wrapper /nix/store/r9jajxg8laz7aampmvhx99x3nm3b963y-xsession
systemd(1)---.sddm-wrapped(1111)---.sddm-helper-wr(17173)---vgfg2cr7cwjak93(17218)---pstree(17224)
1618464740
$0=/nix/store/vgfg2cr7cwjak93x4b1wp3w6s9m0cjgv-xsession-wrapper
UID          PID    PPID  C STIME TTY          TIME CMD
root       17173    1111  0 11:02 ?        00:00:00 /nix/store/97gym94qjpzhr53ri06zjwld6gwbsl94-sddm-0.19.0/libexec/sddm-helper --socket /tmp/sddm-autha60e02a9-9a85-4d50-96bc-c51eaed3e794 --id 2 --start /nix/store/r9jajxg8laz7aampmvhx99x3nm3b963y-xsession --user kiyengar
kiyengar   17218   17173  0 11:02 ?        00:00:00 /nix/store/jdi2v7ir1sr6vp7pc5x0nhb6lpcmg6xg-bash-4.4-p23/bin/bash /nix/store/vgfg2cr7cwjak93x4b1wp3w6s9m0cjgv-xsession-wrapper /nix/store/r9jajxg8laz7aampmvhx99x3nm3b963y-xsession
systemd(1)---.sddm-wrapped(1111)---.sddm-helper-wr(17173)---vgfg2cr7cwjak93(17218)---pstree(17226)
```

Not sure if this is relevant, but here's a snippet from my `configuration.nix`

```
    displayManager = {
      defaultSession = "none+xmonad";
      sddm = {
        enable = true;
      };
      autoLogin = {
        enable = true;
        user = "kiyengar";
      };
    };
```

**Expected behavior**
The `.xprofile` script should be called just once.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05pre282432.311ceed827f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager, nixos-21.05pre282432.311ceed827f, nixos-stable-20.09.3824.dec334fa196, nixos-unstable-21.05pre282432.311ceed827f, nixpkgs-unstable-21.05pre282548.4c87cb87a2d"`
 - channels(kiyengar): `"nixpkgs-unstable-21.05pre281282.4cb48cc2562"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119513
