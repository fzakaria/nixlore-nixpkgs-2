From: "tartavull" <tartavull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system.user.services changes don't apply immediately
Date: Mon, 08 Aug 2022 23:49:22 +0000
Message-ID: <185741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185741
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Adding services require `systemd --user enable {service_name}` before they are functional.

### Steps To Reproduce
1.  Add the following code to configuration.nix
```
  systemd.user.services.wallpaper = {
    script = ''
      ${pkgs.xlibs.xsetroot}/bin/xsetroot -solid "#000000"
    '';
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
  };
```
2. Your wallpaper color won't change unless you do run `systemd --user enable wallpaper` 

### Expected behavior
I want to modify configuration.nix and changes to be immediately applied.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.126, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337975.eabc3821918"`
 - channels(tartavull): `"nixos-22.11pre398249.f44884060cb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185741
