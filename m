From: "JalilArfaoui" <JalilArfaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MediaElch does not find libmediainfo
Date: Sun, 13 Feb 2022 23:53:42 +0000
Message-ID: <159918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159918
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

MediaElch works correctly, except it cannot load StreamDetails. In About/Developer, it complains about not finding libmediainfo.so.0

```
MediaElch 2.8.12 - Coridian

Compiled with Qt version 5.15.3 (64 Release, GCC 10.3.0)
Using Qt version 5.15.3
System: NixOS 21.11 (Porcupine) (x86_64-little_endian-lp64)

Application dir: /nix/store/ambssjd6788n35c7yvg8kqmaqzvz71cl-mediaelch-2.8.12/bin
Settings file: /home/jalil/.config/kvibes/MediaElch.conf
Data dir: /home/jalil/.local/share/kvibes/MediaElch
Qt Translation Path: /nix/store/41zwi3a4c80vvgig5xglchkax37h04k5-qtbase-5.15.3/translations

MediaInfo Version: Unable to load libmediainfo.so.0

Default UI languages: fr-FR

Custom advancedsettings.xml: false
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -i mediaelch` or add it in `/etc/nixos/configuration.nix`
2. start MediaElch and scan some files
3. go to «Stream details» tab and try to «load from files»
4. (3bis) You can also open About/Developer modal to see the message about the missing module.

### Expected behavior
MediaElch should find libmediainfo and be able to use it to get info from media.

### Screenshots

![image](https://user-images.githubusercontent.com/3037833/153780254-f35fec43-1497-4c7c-9e04-3d9d8b9b01a5.png)

### Additional context
NixOS 21.11 with Gnome/Wayland

### Notify maintainers
@Stunkymonkey 
@SuperSandro2000 

### Metadata

```console
 ~  nix-shell -p nix-info --run "nix-info -m"                                       
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.94, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.335665.0f316e4d72d"`
 - channels(jalil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Thanks in advance !

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159918
