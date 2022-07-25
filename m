From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgres fails to start if locale is not set explicitely
Date: Mon, 25 Jul 2022 09:17:18 +0000
Message-ID: <182798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182798
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The postgres service fails to start after rebuilding my system with the following error:
```
The database was initialized with LC_COLLATE "en_US.UTF-8",  which is not recognized by setlocale().
```
Upon further investigation I noticed that setting `i18n.supportedLocales` explicitely resolves the problem. Adding this to my configuration results in postgres running without errors as it did before:

```nix
  i18n.supportedLocales = [
    "en_US.UTF-8/UTF-8"
    "en_DK.UTF-8/UTF-8"
  ];
```


I am running postgres 11 and my default locale is set to
```nix
    i18n.defaultLocale = "en_DK.UTF-8";
```

This might be related to https://github.com/NixOS/nixpkgs/pull/177318

### Steps To Reproduce
Steps to reproduce the behavior:
1. 
```nix
    i18n.defaultLocale = "en_DK.UTF-8";
    services.postgresql.enable =  true;
    services.postgresql.package = pkgs.postgresql_11;
```
2. `nixos-rebuild switch`
3. `systemctl status postgres.service`

### Expected behavior
Postgres works with the default `i18l.defaultLocale` setting

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@SuperSandro2000 @thoughtpolice @danbst

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.11 (Raccoon), 22.11.20220714.8591f14`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/xd5ma751ipnmx4vfli808rl1gsc6gp0y-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182798
