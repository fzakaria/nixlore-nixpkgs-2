From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openldap fails to start in certain configurations, missing /run/slapd folder
Date: Mon, 26 Dec 2022 21:35:39 +0000
Message-ID: <207878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207878
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I recently upgraded NixOS and running an old OpenLDAP setup quickly/haphazardly "ported" to the "new" openldap module format. Porting in this context meaning I am using the backdoor that avoids having to define your configuration in Nix. 

```
    openldap = {
      enable = true;
      configDir = "/etc/openldap/slapd.d";
      mutableConfig = true;
    };
```

Currently slapd fails to start with this error every time:

`slaptest[553457]: unable to open file "/run/slapd/slapd.pid": 13 (Permission denied)`

Creating /run/slapd and chowning to  openldap:openldap makes it work, however, upon shutdown it will delete the folder so you need to do it again. 

### Expected behavior
OpenLDAP starts, creates its /run/slapd folder before trying to put a pidfile inside

### Notify maintainers
@kwohlfahrt

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 22.11 (Raccoon), 22.11.1151.26692720638`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(fran): `""`
 - channels(root): `"nixos-22.11-small, nixos-22.05-22.05, nixos-22.11-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207878
