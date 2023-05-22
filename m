From: "luxus" <luxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeRadius with winbind/mschap for AD auth
Date: Mon, 22 May 2023 12:25:53 +0000
Message-ID: <233398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233398
X-GitHub-Login: luxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
i'm trying to get freeradius with AD via mschap working


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install freeradius
2. enable the mschap module
3.
```
Error: /etc/raddb/mods-enabled/mschap[11]: 'winbind' is not enabled in this build.
Error: /etc/raddb/mods-enabled/mschap[11]: Instantiation failed for module "mschap"
```

### Expected behavior
i was expecting that support for mschap/winbind is built-in



### Additional context
i tried to overwrite 
  ```nix
  nixpkgs.overlays = [
    (self: super: {
      freeradius = super.freeradius.overrideAttrs (oldAttrs: {
        buildInputs = oldAttrs.buildInputs ++ [ self.samba ];
      });
    })
  ];
  ```
  and it builds fine. but I'm pretty new to this overriding stuff
  i now get ```
  rlm_mschap .............. OK ... without opendirectory support
                                 without direct winbind support
                                 ```
  https://wiki.freeradius.org/guide/Active-Directory-direct-via-winbind#compiling-and-installing-freeradius
  is talking about `--with-winbind-dir=/opt/samba4.2` i guess that needs to be added?

### Notify maintainers
@sheenobu @WilliButz @AndersonTorres 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.29, NixOS, 23.05 (Stoat), 23.05.20230518.48a0fb7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233398
