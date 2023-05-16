From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `regreet` issue with `00-nixos.conf`
Date: Tue, 16 May 2023 08:50:58 +0000
Message-ID: <232184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232184
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when switching my conf, I get
```
/etc/tmpfiles.d/00-nixos.conf:25: Failed to resolve group 'mangoiv'.
/etc/tmpfiles.d/00-nixos.conf:26: Failed to resolve group 'mangoiv'.
```
This seems to be the issue:
```
  25   │ d /var/log/regreet 0755 greeter mangoiv - -
  26   │ d /var/cache/regreet 0755 greeter mangoiv - -
```
```
    systemd.tmpfiles.rules = let
      user = config.services.greetd.settings.default_session.user;
    in [
      "d /var/log/regreet 0755 greeter ${user} - -"
      "d /var/cache/regreet 0755 greeter ${user} - -"
    ];
```
this probably has to be changed

### Expected behavior

No error

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1-zen1, NixOS, 23.05 (Stoat), 23.05.20230515.17a6895`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.14.0pre20230128_792d83f`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232184
